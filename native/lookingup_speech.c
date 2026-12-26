/*
 * Looking Up Access speech bridge (GDNative, Godot 3.6, 64-bit).
 * Loads prism.dll from its own folder. The scripts call, with "standard_varcall":
 *   la_open()                 -> String: backend name, or "error: ..."
 *   la_say(text, interrupt)   -> bool
 *   la_quiet()                -> bool
 * A missing prism.dll never stops the game.
 */
#define WIN32_LEAN_AND_MEAN
#include <windows.h>
#include <stdbool.h>
#include <stdint.h>
#include <stdio.h>
#include <string.h>
#include <gdnative_api_struct.gen.h>

static const godot_gdnative_core_api_struct *api;

typedef struct PrismConfigRaw {
  uint8_t bytes[128]; /* larger than PrismConfig; prism_config_init fills it */
} PrismConfigRaw;

typedef PrismConfigRaw (__cdecl *fn_config_init)(void);
typedef void *(__cdecl *fn_init)(PrismConfigRaw *cfg);
typedef void *(__cdecl *fn_acquire_best)(void *ctx);
typedef int (__cdecl *fn_backend_init)(void *backend);
typedef const char *(__cdecl *fn_backend_name)(void *backend);
typedef int (__cdecl *fn_output)(void *backend, const char *text, bool interrupt);
typedef int (__cdecl *fn_speak)(void *backend, const char *text, bool interrupt);
typedef int (__cdecl *fn_braille)(void *backend, const char *text);
typedef int (__cdecl *fn_stop)(void *backend);

static HMODULE g_prism;
static void *g_ctx;
static void *g_backend;
static fn_output p_output;
static fn_speak p_speak;
static fn_braille p_braille;
static fn_stop p_stop;
static char g_backend_name[64] = "none";
static char g_error[256] = "";
static CRITICAL_SECTION g_lock;
static volatile LONG g_lock_ready;

static void lock_init(void) {
  if (InterlockedCompareExchange(&g_lock_ready, 1, 0) == 0)
    InitializeCriticalSection(&g_lock);
}

static void own_folder(wchar_t *out, DWORD size) {
  HMODULE self = NULL;
  GetModuleHandleExW(GET_MODULE_HANDLE_EX_FLAG_FROM_ADDRESS |
                         GET_MODULE_HANDLE_EX_FLAG_UNCHANGED_REFCOUNT,
                     (LPCWSTR)&own_folder, &self);
  DWORD n = GetModuleFileNameW(self, out, size);
  while (n > 0 && out[n - 1] != L'\\' && out[n - 1] != L'/') n--;
  out[n] = 0;
}

static int la_init(void) {
  lock_init();
  EnterCriticalSection(&g_lock);
  if (g_backend) { LeaveCriticalSection(&g_lock); return 1; }

  wchar_t path[MAX_PATH];
  own_folder(path, MAX_PATH);
  wcsncat(path, L"prism.dll", MAX_PATH - wcslen(path) - 1);
  g_prism = LoadLibraryExW(path, NULL, LOAD_WITH_ALTERED_SEARCH_PATH);
  if (!g_prism) {
    snprintf(g_error, sizeof g_error, "prism.dll not found next to bridge (error %lu)", GetLastError());
    LeaveCriticalSection(&g_lock);
    return 0;
  }

  fn_config_init p_config_init = (fn_config_init)GetProcAddress(g_prism, "prism_config_init");
  fn_init p_init = (fn_init)GetProcAddress(g_prism, "prism_init");
  fn_acquire_best p_best = (fn_acquire_best)GetProcAddress(g_prism, "prism_registry_acquire_best");
  fn_backend_init p_binit = (fn_backend_init)GetProcAddress(g_prism, "prism_backend_initialize");
  fn_backend_name p_bname = (fn_backend_name)GetProcAddress(g_prism, "prism_backend_name");
  p_output = (fn_output)GetProcAddress(g_prism, "prism_backend_output");
  p_speak = (fn_speak)GetProcAddress(g_prism, "prism_backend_speak");
  p_braille = (fn_braille)GetProcAddress(g_prism, "prism_backend_braille");
  p_stop = (fn_stop)GetProcAddress(g_prism, "prism_backend_stop");
  if (!p_config_init || !p_init || !p_best || !p_binit || !p_speak) {
    snprintf(g_error, sizeof g_error, "prism.dll is missing expected functions");
    LeaveCriticalSection(&g_lock);
    return 0;
  }

  static PrismConfigRaw cfg;
  cfg = p_config_init();
  g_ctx = p_init(&cfg);
  if (!g_ctx) {
    snprintf(g_error, sizeof g_error, "prism_init failed");
    LeaveCriticalSection(&g_lock);
    return 0;
  }
  void *backend = p_best(g_ctx);
  if (!backend) {
    snprintf(g_error, sizeof g_error, "no speech backend available");
    LeaveCriticalSection(&g_lock);
    return 0;
  }
  int err = p_binit(backend);
  if (err != 0 && err != 15 /* already initialized */) {
    snprintf(g_error, sizeof g_error, "backend initialize returned %d", err);
    LeaveCriticalSection(&g_lock);
    return 0;
  }
  g_backend = backend;
  if (p_bname) {
    const char *n = p_bname(backend);
    if (n) snprintf(g_backend_name, sizeof g_backend_name, "%s", n);
  }
  LeaveCriticalSection(&g_lock);
  return 1;
}

static int la_speak(const char *utf8, int interrupt) {
  if (!utf8 || !*utf8) return 0;
  if (!g_backend && !la_init()) return 0;
  EnterCriticalSection(&g_lock);
  int err = -1;
  if (p_output) err = p_output(g_backend, utf8, interrupt != 0);
  if (err != 0) {
    /* backend without combined output: speak, then braille best-effort */
    err = p_speak(g_backend, utf8, interrupt != 0);
    if (p_braille) p_braille(g_backend, utf8);
  }
  LeaveCriticalSection(&g_lock);
  return err == 0;
}

static int la_braille(const char *utf8) {
  if (!utf8 || !p_braille || (!g_backend && !la_init())) return 0;
  EnterCriticalSection(&g_lock);
  int err = p_braille(g_backend, utf8);
  LeaveCriticalSection(&g_lock);
  return err == 0;
}

static int la_stop(void) {
  if (!g_backend || !p_stop) return 0;
  EnterCriticalSection(&g_lock);
  int err = p_stop(g_backend);
  LeaveCriticalSection(&g_lock);
  return err == 0;
}

static const char *la_backend_name(void) { return g_backend_name; }
static const char *la_last_error(void) { return g_error; }


void GDN_EXPORT godot_gdnative_init(godot_gdnative_init_options *o) { api = o->api_struct; }
void GDN_EXPORT godot_gdnative_terminate(godot_gdnative_terminate_options *o) { (void)o; api = NULL; }

static godot_variant from_bool(int v) {
  godot_variant r;
  api->godot_variant_new_bool(&r, v != 0);
  return r;
}

godot_variant GDN_EXPORT la_open(godot_array *args) {
  (void)args;
  char text[320];
  if (la_init()) snprintf(text, sizeof text, "%s", la_backend_name());
  else snprintf(text, sizeof text, "error: %s", la_last_error());
  godot_string s = api->godot_string_chars_to_utf8(text);
  godot_variant r;
  api->godot_variant_new_string(&r, &s);
  api->godot_string_destroy(&s);
  return r;
}

godot_variant GDN_EXPORT la_say(godot_array *args) {
  if (api->godot_array_size(args) < 2) return from_bool(0);
  godot_variant t = api->godot_array_get(args, 0), i = api->godot_array_get(args, 1);
  godot_string s = api->godot_variant_as_string(&t);
  godot_char_string u = api->godot_string_utf8(&s);
  int ok = la_speak(api->godot_char_string_get_data(&u), api->godot_variant_as_bool(&i));
  api->godot_char_string_destroy(&u);
  api->godot_string_destroy(&s);
  api->godot_variant_destroy(&t);
  api->godot_variant_destroy(&i);
  return from_bool(ok);
}

godot_variant GDN_EXPORT la_quiet(godot_array *args) { (void)args; return from_bool(la_stop()); }
