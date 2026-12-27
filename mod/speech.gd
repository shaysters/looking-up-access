extends Reference
# Sends text to the screen reader through Prism (lookingup_speech.dll).

var backend = ""
var muted = false # test runs only: text is logged, not spoken
var history = []
var count = 0
var _native = null

func open(folder):
	var library = GDNativeLibrary.new()
	var config = ConfigFile.new()
	config.set_value("general", "singleton", false)
	config.set_value("general", "load_once", true)
	config.set_value("general", "symbol_prefix", "godot_")
	config.set_value("general", "reloadable", false)
	config.set_value("entry", "Windows.64", folder + "/lookingup_speech.dll")
	library.config_file = config
	_native = GDNative.new()
	_native.library = library
	if not _native.initialize():
		backend = "error: lookingup_speech.dll did not load"
		_native = null
		return false
	backend = str(_native.call_native("standard_varcall", "la_open", []))
	return not backend.begins_with("error")

func say(text, interrupt = true):
	text = text.strip_edges()
	if text == "":
		return
	history.append(text)
	count += 1
	if history.size() > 200:
		history.pop_front()
	if muted:
		pass
	elif _native:
		_native.call_native("standard_varcall", "la_say", [text, interrupt])

func close():
	# without this the game crashes in its last moment, after everything is saved
	if _native:
		_native.terminate()
		_native = null

func quiet():
	if _native and not muted:
		_native.call_native("standard_varcall", "la_quiet", [])
