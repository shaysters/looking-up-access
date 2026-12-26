extends Node
# Looking Up Access: loaded by override.cfg next to the game. Reads the running
# game's screens and speaks them; it never changes a game file.

const VERSION = "0.9.0"
const HELP = "Arrow keys: go through what is here. Enter: use it, or go on in a conversation. Home and End: first and last. l: describe the picture. r: repeat. i: what you carry. g: repeat the last line with highlighted words. t: time left. m: settings of the mod. h: this help. Escape: pause."
# Text colours are the only sign of who speaks.
const SPEAKERS = {"#FF0281": "Stranger", "#FF0000": "Creature"}

var folder = ""
var speech = null
var settings = null
var names = null
var pictures = null

var _scene = null       # what is in ActiveSceneContainer
var _room = null        # current game scene, in Gameplay
var _popup = null
var _items = []         # what the arrow keys go through
var _focus = null
var _line = null        # dialogue line last read
var _speaker = ""
var _picture = ""       # textures last described
var _overlays = []
var _met = {}           # people of The Recall already described; they come and go with every line
var _seen = {}          # pictures already described in this game, with what lay on them
var _carried = []
var _labels = {}
var _goal = ""
var _last = ""
var _settings_open = false
var _settings_index = 0
var _text_index = -1
var _timer = null
var _time_said = 0
var _timer_id = 0
var _timer_said = -100000
var _later = ""
var _timer_seen = -100000
var _tags = RegEx.new()
var _colour = RegEx.new()
var _settle = 0.0
var _busy_until = 0     # when the last text has probably been spoken
var _usable = null      # names of the spots that can be used
var _press_up = null    # the wall press of The Relapse

func _ready():
	pause_mode = Node.PAUSE_MODE_PROCESS
	_tags.compile("\\[/?[a-z]+[^\\]]*\\]")
	_colour.compile("\\[color=(#[0-9A-Fa-f]{6})\\]")
	folder = OS.get_executable_path().get_base_dir() + "/LookingUpAccess"
	speech = load(folder + "/speech.gd").new()
	settings = load(folder + "/settings.gd").new()
	names = load(folder + "/names.gd").new()
	pictures = load(folder + "/pictures.gd").new()
	names.relapse = load(folder + "/names_relapse.gd").new()
	pictures.relapse = load(folder + "/pictures_relapse.gd").new()
	names.recall = load(folder + "/names_recall.gd").new()
	pictures.recall = load(folder + "/pictures_recall.gd").new()
	var ok = speech.open(folder)
	print("Looking Up Access ", VERSION, ", speech: ", speech.backend)
	var dev = folder + "/dev"
	if Directory.new().file_exists(dev + "/dev.gd"):
		speech.muted = true
		var d = load(dev + "/dev.gd").new()
		d.dir = dev
		d.mod = self
		add_child(d)
	if ok:
		say("Looking Up Access " + VERSION + ". Press h for help.", false)

func say(text, interrupt = true):
	_last = text
	var now = OS.get_ticks_msec()
	_busy_until = (now if interrupt else max(now, _busy_until)) + 400 + len(text) * 60
	speech.say(text, interrupt)

func plain(text):
	return _tags.sub(str(text), "", true).strip_edges()

# ---- finding out what is on screen ----

func _active():
	var c = get_tree().root.get_node_or_null("Main/ActiveSceneContainer")
	if not c or c.get_child_count() == 0:
		return null
	return c.get_child(c.get_child_count() - 1)

func _game_room(scene):
	var h = scene.get_node_or_null("GameSceneHolder")
	if not h or h.get_child_count() == 0:
		return null
	return h.get_child(h.get_child_count() - 1)

func _balloon():
	var main = get_tree().root.get_node_or_null("Main")
	if not main:
		return null
	for i in range(main.get_child_count() - 1, -1, -1):
		var c = main.get_child(i)
		if c is CanvasLayer and not c.is_queued_for_deletion() and "dialogue_label" in c:
			return c
	return null

func _find_popup(scene):
	var parent = scene
	if scene.has_node("CanvasLayer") and scene.name == "MainMenu":
		parent = scene.get_node("CanvasLayer")
	var found = null
	for c in parent.get_children():
		if c is Control and c.is_visible_in_tree() and (c.name.begins_with("Warning") or c.name in ["UI_Pause", "DeleteSavesContainer", "AccessibilityContainer"]):
			found = c
	return found

func _buttons(node, into):
	for c in node.get_children():
		if c is CanvasItem and not c.visible:
			continue
		if c is BaseButton:
			into.append(c)
		_buttons(c, into)

func _texts(node, into):
	for c in node.get_children():
		if c is CanvasItem and not c.visible:
			continue
		if c is CanvasItem and c.modulate.a * c.self_modulate.a < 0.1:
			continue
		if c is BaseButton or c.name in ["Controls", "UI_Timer", "LabelGameVersion", "LabelTitle", "TutorialText"]:
			continue
		if c is Label and c.text != "":
			into.append(tr(c.text).replace("\n", " "))
		elif c is RichTextLabel and (c.bbcode_text != "" or c.text != ""):
			into.append(plain(tr(c.bbcode_text if c.bbcode_enabled and c.bbcode_text != "" else c.text)))
		_texts(c, into)

func _list(scene, room, popup):
	var found = []
	if popup:
		_buttons(popup, found)
	elif room:
		_buttons(room.get_node("InteractAreas") if room.has_node("InteractAreas") else room, found)
		if found.empty() and _file(room) == "ES1_Ending_Final":
			_buttons(room.get_node("UI"), found) # its buttons are not spots in the picture
		var usable = []
		for b in found:
			if not b.disabled:
				usable.append(b)
		return usable
	else:
		_buttons(scene, found)
	return found

# ---- the loop ----

func _process(dt):
	var scene = _active()
	if not scene or scene.is_queued_for_deletion():
		return
	var room = _game_room(scene)
	var popup = _find_popup(scene)
	if scene != _scene:
		_scene = scene
		_room = null
		_popup = null
		_forget()
		_text_index = -1
		_seen = {}
		_met = {}
		_carried = []
		_speaker = ""
		if not room:
			_open_screen(scene)
	if room != _room:
		_room = room
		_press_up = null
		_forget()
		_settle = 0.0
	if room:
		_offer_calendar(room)
	_settle += dt
	_items = _list(scene, room, popup)
	if room:
		_watch_picture(room, scene)
		_watch_carried(room)
		_watch_time(scene)
		_watch_press(room)
	if popup != _popup:
		_popup = popup
		_focus = null
		if popup:
			_open_popup(popup)
		elif not room:
			say(_screen_title(scene), true)
	_watch_dialogue()
	if not popup:
		_watch_labels(scene)
	if room and not popup:
		_follow_steps()
	_watch_focus()

func _forget():
	_usable = null
	_focus = null
	_labels = {}
	_picture = ""
	_overlays = []

func _screen_title(scene):
	var t = names.screen(scene.name, self)
	var note = scene.get_node_or_null("LabelWarning")
	if note and note.visible:
		t += " " + tr(note.text)
	return t

func _open_screen(scene):
	var t = _screen_title(scene)
	if t != "":
		say(t, true)

func _open_popup(popup):
	var parts = []
	var title = popup.find_node("LabelTitle", true, false)
	if title and title.is_visible_in_tree():
		parts.append(tr(title.text))
	_texts(popup, parts)
	say(". ".join(PoolStringArray(parts)).replace(".. ", ". ").replace("?. ", "? ").replace("!. ", "! "), true)

func _watch_dialogue():
	var b = _balloon()
	var line = b.dialogue if b and b.dialogue else null
	if not line or not is_instance_valid(line):
		if not b:
			_line = null
		return
	var id = line.get_instance_id()
	if id == _line:
		return
	var following = _line != null
	_line = id
	var raw = str(line.dialogue)
	var text = plain(raw)
	var who = "You"
	for m in _colour.search_all(raw):
		var c = m.get_string(1).to_upper()
		if c == "#F5F12A":
			_goal = text
			if raw.trim_prefix("[wave]").to_upper().begins_with("[COLOR=#F5F12A]"):
				who = "" # a message of the game, not speech
		elif raw.find("[color=") <= 25:
			who = SPEAKERS.get(c, names.speaker(c, _room))
	var key = str(line.get("translation_key"))
	if who == "You" and _narrated(key) or who != "Stranger" and key.find("game_over") >= 0:
		who = "" # the storyteller
		_speaker = "Storyteller"
	if text == "...":
		text = "You say nothing." if who == "You" else who + " says nothing."
	elif settings.value("speakers") == 0 and who != "" and who != _speaker and (who != "You" or _speaker != ""):
		text = who + ": " + text
	if who != "":
		_speaker = who
	say(text, following)

func _narrated(key):
	for part in ["game_over", "_be_chapter_", "_ge_chapter_", "_te_chapter_"]:
		if key.find(part) >= 0:
			return true
	return false

func _watch_picture(room, scene):
	var place = room.get_node_or_null("UI/Place")
	var t = place.texture.resource_path if place and place.texture else ""
	var over = []
	_overlays_in(room.get_node_or_null("UI/ExtraOverPlace"), over)
	for c in room.get_node("UI").get_children() if room.has_node("UI") else []:
		if c is TextureRect and c.name != "Place":
			_add_overlay(c, over)
	if _settle < 0.1: # the room is still being set up
		return
	if t != _picture and _picture != "" and pictures.describe(t, over, "") == pictures.describe(_picture, _overlays, ""):
		_picture = t # another frame of the same picture, such as television static
	if t != _picture and _picture != "" and pictures.relapse.only_taken(t):
		_picture = t # the same picture without the thing just picked up; that is said already
	if t != _picture:
		_picture = t
		_overlays = over
		var full = pictures.describe(t, _new_people(over), room.name)
		var mode = settings.value("pictures")
		if _hurried(scene) or names.relapse.is_chase(_file(room)) and _file(room) != "Dlc0_C3_28":
			full = pictures.short(t)
		if mode == 0 and _seen.has(t) and room.has_node("InteractAreas") and room.get_node("InteractAreas").get_child_count():
			var parts = [pictures.short(t)]
			for o in over:
				if not o in _seen[t] and _new_people([o]).size():
					parts.append(pictures.overlay(o))
			full = " ".join(PoolStringArray(parts))
		if _hurried(scene):
			_later = full # the name of the spot comes first
		elif mode != 2 and full != "":
			say(full, false)
		_seen[t] = over
	elif over != _overlays:
		for o in over:
			if not o in _overlays and settings.value("pictures") != 2 and _new_people([o]).size() and pictures.overlay(o) != "":
				say(pictures.overlay(o), false)
		_overlays = over
		_seen[t] = over

func _new_people(over):
	var new = []
	for o in over:
		if o.find("extra_story_1") < 0 or not _met.has(o) or _met[o] == Engine.get_idle_frames():
			new.append(o)
		if o.find("extra_story_1") >= 0 and not _met.has(o):
			_met[o] = Engine.get_idle_frames()
	return new

func _overlays_in(node, into):
	if node and node.visible:
		for c in node.get_children():
			if c is TextureRect:
				_add_overlay(c, into)

func _add_overlay(c, into):
	if c.visible and c.texture and c.modulate.a * c.self_modulate.a > 0.1 and c.texture.resource_path.find("/sprites/locations/") >= 0:
		into.append(c.texture.resource_path)

func _file(room):
	return room.filename.get_file().get_basename()

func carried_names():
	var found = []
	if _room and _room.has_node("UI/Items"):
		for c in _room.get_node("UI/Items").get_children():
			if c is TextureRect and c.visible and _room.get_node("UI/Items").visible:
				found.append(names.item(c.name))
	return found

func _watch_carried(room):
	var now = carried_names()
	for n in now:
		if not n in _carried: # cutscenes hide what you carry for a while
			say("You now have: " + n, false)
			_carried.append(n)

func _watch_labels(scene):
	var texts = []
	if _room:
		_texts(_room.get_node("UI"), texts)
		if _room.has_node("Intro"):
			_texts(_room.get_node("Intro"), texts)
		_texts(scene.get_node("UI_Gameplay"), texts)
	elif scene.name == "Credits":
		_texts(scene, texts)
	else:
		return
	var seen = {}
	for t in texts:
		if t != "":
			seen[t] = true
			if not _labels.has(t):
				say(t, false)
	_labels = seen

# ---- hidden calendars ----
# The Relapse hides ten calendar pages that only a mouse can reach. Each gets a button of its own.

func _calendar(room):
	for c in room.get_node("UI").get_children() if room.has_node("UI") else []:
		if c.is_in_group("hidden_calendars") and not c.is_queued_for_deletion() and c.visible and c.has_node("CalendarSprite") and c.get_node("CalendarSprite").visible:
			return c
	return null

func _offer_calendar(room):
	var areas = room.get_node_or_null("InteractAreas")
	if not areas:
		return
	var b = areas.get_node_or_null("HiddenCalendar")
	var c = _calendar(room)
	if c and not b:
		b = Button.new()
		b.name = "HiddenCalendar"
		b.flat = true
		b.modulate.a = 0
		b.mouse_filter = Control.MOUSE_FILTER_IGNORE
		b.connect("pressed", self, "_take_calendar")
		areas.add_child(b)
	elif b and not c:
		b.queue_free()

func _take_calendar():
	var c = _calendar(_room) if is_instance_valid(_room) else null
	if c and not _balloon():
		var click = InputEventMouseButton.new()
		click.button_index = BUTTON_LEFT
		click.pressed = false # the page reacts to letting go of the button
		c.get_node("CalendarArea").emit_signal("input_event", get_viewport(), click, 0)

# ---- timed parts ----

func _hurried(scene):
	var timer = scene.get("timer_to_show")
	return timer != null and is_instance_valid(timer) and not timer.is_stopped()

func _watch_time(scene):
	var timer = scene.get("timer_to_show")
	if not timer or not is_instance_valid(timer) or timer.is_stopped():
		_timer = null
		return
	var mode = settings.value("time")
	if timer != _timer:
		_timer = timer
		if mode == 1 and not (timer.get_instance_id() == _timer_id and timer.time_left <= _time_said):
			timer.start(timer.time_left * 2)
		var left_now = int(ceil(timer.time_left))
		if timer.get_instance_id() == _timer_id and left_now <= _time_said:
			pass # still the same count after changing rooms
		elif OS.get_ticks_msec() - _timer_seen < 15000: # the next room of a chase
			if mode != 2:
				say(str(left_now) + " seconds.", false)
		else:
			say(tr("gameplay_action_phase_tutorial") + " " + ("No time limit." if mode == 2 else str(left_now) + " seconds."), true)
			_timer_said = OS.get_ticks_msec()
		_time_said = left_now
		_timer_id = timer.get_instance_id()
	_timer_seen = OS.get_ticks_msec()
	if mode == 2:
		if timer.time_left < timer.wait_time - 1:
			timer.start(timer.wait_time)
		return
	var left = int(ceil(timer.time_left))
	if left < _time_said and (left in [3, 5, 10, 15] or (left > 15 and left % 10 == 0)):
		say(str(left), false)
	_time_said = left

func _watch_press(room):
	# It moves every second, so only one word each time, and only while its way is chosen.
	if _file(room) == "Dlc0_C3_48" and settings.value("time") > 0:
		# the figure comes closer every 3 seconds until the choice is made
		var steps = room.find_node("TimerNextEnemyStep", true, false)
		if steps and not steps.is_stopped() and steps.time_left <= steps.wait_time and steps.wait_time < 5:
			steps.start(6 if settings.value("time") == 1 else 20)
	if _file(room) != "Dlc0_C1_21":
		return
	var up = _picture.ends_with("_21_1.png")
	if up == _press_up:
		return
	_press_up = up
	var timer = room.find_node("TimerCrush", true, false)
	if timer and settings.value("time") > 0:
		timer.start((3.0 if settings.value("time") == 1 else 6.0) if up else 1.0)
	if _focus and is_instance_valid(_focus) and _focus.name == "Forward" and not _balloon() and OS.get_ticks_msec() > _busy_until:
		speech.say("Up" if up else "Down")

# ---- moving through the list ----

func _follow_steps():
	# In a timed part the next thing to use stands out by its icon as soon as it
	# appears, so the focus goes there instead of leaving a search through blocked spots.
	var now = []
	if _usable == null and _file(_room) == "Dlc0_C1_26_1":
		_usable = ["Left"] # start at the furniture, not at the way back to the water
	for b in _items:
		if names.kind(b) != "blocked":
			now.append(b.name)
	if _usable != null and _hurried(_scene) and not _balloon():
		var lost = _focus != null and not (is_instance_valid(_focus) and _focus in _items)
		for b in _items:
			if b.name in now and (lost or not b.name in _usable) and b.name != "Back":
				b.grab_focus()
				break
	_usable = now

func _watch_focus():
	var owner = null
	for b in _items:
		if b.has_focus():
			owner = b
	var hurried = _room and _hurried(_scene)
	if owner and owner != _focus:
		# old picture descriptions must not hold up a timed part
		say(describe_item(owner), _focus != null or hurried and OS.get_ticks_msec() - _timer_said > 1500)
	if owner:
		_focus = owner
	if _later != "" and (owner or not hurried):
		if settings.value("pictures") != 2 and OS.get_ticks_msec() - _timer_said > 1500:
			say(_later, false)
		_later = ""

func describe_item(b):
	var parts = [names.button(b, _room, _scene, self)]
	if _room and not _popup and _hurried(_scene):
		return parts[0] # no time for more
	if _room and not _popup:
		if settings.value("kinds") == 0 and not b.name in ["BtnWishlist", "BtnMainMenu"]:
			parts.append(names.kind(b))
	elif b.disabled and _scene and _scene.name.begins_with("Chapters"):
		parts.append("locked")
	if settings.value("position") == 0 and _items.size() > 1:
		parts.append(str(_items.find(b) + 1) + " of " + str(_items.size()))
	return ", ".join(PoolStringArray(parts))

# The demo can only be paused with the mouse, so Escape presses its buttons.
func _escape():
	if not _scene:
		return false
	for n in (["BtnResume", "BtnDeleteSavesCancel", "BtnCancel", "BtnCancelExplore"] if _popup else ["BtnReturn", "BtnPause"]):
		var b = (_popup if _popup else _scene).find_node(n, true, false)
		if b is BaseButton and b.is_visible_in_tree() and not b.disabled:
			b.emit_signal("pressed")
			return true
	return false

func _step(step, edge = false):
	if _items.empty():
		say("Nothing to choose right now.")
		return
	var at = -1
	for i in _items.size():
		if _items[i].has_focus():
			at = i
	if edge:
		at = 0 if step > 0 else _items.size() - 1
	elif at == -1:
		at = 0
	else:
		at = posmod(at + step, _items.size())
	var b = _items[at]
	_focus = b
	b.grab_focus()
	say(describe_item(b))

func _adjust(step):
	# volume: left and right press the game's own minus and plus buttons
	for b in _items:
		if b.has_focus():
			var other = names.volume_partner(b, step)
			if other:
				other.emit_signal("pressed")
				yield(get_tree(), "idle_frame")
				say(names.volume_text(b))
				return true
	return false

func _input(event):
	if not event is InputEventKey or not event.pressed:
		return
	var k = event.scancode if event.scancode else event.physical_scancode
	if event.control or event.alt or event.meta:
		return
	if _settings_open:
		_settings_key(k)
		_keep(event)
		return
	var used = true
	var talking = _balloon() != null
	match k:
		KEY_DOWN, KEY_RIGHT, KEY_UP, KEY_LEFT:
			if talking:
				used = false
			elif k in [KEY_LEFT, KEY_RIGHT] and names.is_volume(_focus) and is_instance_valid(_focus):
				_adjust(1 if k == KEY_RIGHT else -1)
			else:
				_step(1 if k in [KEY_DOWN, KEY_RIGHT] else -1)
		KEY_ESCAPE:
			if InputMap.has_action("pause") or (not event.echo and not _escape()):
				return # the full game does this by itself
		KEY_HOME:
			_step(1, true)
		KEY_END:
			_step(-1, true)
		KEY_L:
			if _room:
				say(pictures.describe(_picture, _overlays, _room.name) + (" A small calendar page is half hidden here." if _calendar(_room) else ""))
			elif _scene:
				var art = _scene.get_node_or_null("ParallaxBackground/ParallaxLayer0/Sprite")
				say(pictures.screen(_scene.name, art.texture.resource_path if art and art.texture else ""))
		KEY_R:
			speech.say(_last)
		KEY_I:
			var c = carried_names()
			say("You carry: " + ", ".join(PoolStringArray(c)) if c.size() else "You carry nothing.")
		KEY_G:
			say(_goal if _goal != "" else "Nothing highlighted yet.")
		KEY_T:
			if _timer:
				say("No time limit." if settings.value("time") == 2 else str(int(ceil(_timer.time_left))) + " seconds left.")
			else:
				say("No timer is running.")
		KEY_M:
			_open_settings()
		KEY_H:
			say(HELP)
		_:
			used = false
	if used:
		_keep(event)

func _keep(_event):
	get_tree().set_input_as_handled()

var _was_paused = false
var _halted = null

func _open_settings():
	# The game polls Escape itself, so it is stopped (timers too) while the list is open.
	_settings_open = true
	_was_paused = get_tree().paused
	get_tree().paused = true
	_halted = _scene
	if is_instance_valid(_halted):
		_halted.set_process(false)
	say("Mod settings, game paused. Up and down to choose, left and right to change, Escape to close. " + settings.text(_settings_index))

func _close_settings():
	say("Settings closed.")
	yield(get_tree(), "idle_frame")
	yield(get_tree(), "idle_frame")
	_settings_open = false
	get_tree().paused = _was_paused
	if is_instance_valid(_halted):
		_halted.set_process(true)

func _settings_key(k):
	var n = settings.ITEMS.size()
	match k:
		KEY_DOWN:
			_settings_index = posmod(_settings_index + 1, n)
			say(settings.text(_settings_index))
		KEY_UP:
			_settings_index = posmod(_settings_index - 1, n)
			say(settings.text(_settings_index))
		KEY_RIGHT, KEY_ENTER, KEY_KP_ENTER:
			_change(1)
		KEY_LEFT:
			_change(-1)
		KEY_ESCAPE, KEY_M:
			_close_settings()

func _change(step):
	var saved = settings.change(_settings_index, step)
	say(settings.text(_settings_index) + ("" if saved else ". Could not be saved."))
