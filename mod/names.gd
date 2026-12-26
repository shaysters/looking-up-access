extends Reference

var relapse = null # names_relapse.gd
var recall = null # names_recall.gd
# Spoken names for the game's spots, which on screen are only small icons.

const SPOTS = {
	# bedroom
	"Bed": "Bed", "BedWindow": "Window", "BedPainting": "Painting", "BedPhoto": "Photo on the nightstand",
	"ToBedroomDesk": "Desk side of the room", "ToBedroomBed": "Bed side of the room",
	"BookAlt": "Notebook", "BookCorrect": "Anatomy book", "BookExam": "Anatomy book", "Drawings": "Drawings on the wall",
	"Shelf": "Shelf", "Window": "Window", "Wardrobe": "Wardrobe", "WindowDetails": "Sky",
	"Tool": "Hooked pole", "Clothes": "Hanging clothes", "ClothesDown": "Folded clothes", "Empty": "Bottom of the wardrobe",
	"ClothesEmpty": "Hanging clothes", "ClothesDownEmpty": "Folded clothes",
	# corridors and hall
	"MainCorridorDecorations": "Small table", "MainCorridorBoxes": "Boxes", "Trapdoor": "Trapdoor in the ceiling",
	"TrapdoorClosed": "Trapdoor latch", "TrapdoorOpened": "Stairs up", "ReturnFromOpened": "Back down",
	"ToBedroom": "Bedroom", "ToKitchen": "Kitchen", "ToBathroom": "Bathroom", "ToHall": "Front door", "ToMainCorridor": "Main corridor",
	"Hall": "Front door", "Umbrella": "Umbrella", "Hole": "Peephole", "Newspapers": "Post in the letterbox",
	"BathroomDoor": "Bathroom door", "Sign": "Toilet sign", "WindowCourtyard": "Window", "WindowCourtyardWater": "Window",
	"Decorations": "Plant", "Boxes": "Boxes", "Painting": "Painting", "Details": "House opposite", "Details1": "Sky",
	"CalendarsCorridorToKitchen": "Calendar pages on the floor",
	# kitchen
	"ToSinkMainView": "Sink side of the kitchen", "ToFridgeMainView": "Table side of the kitchen", "Fridge": "Fridge", "Table": "Table",
	"FridgeWindow": "Window", "Plant": "Plant", "Sink": "Sink", "Dishes": "Clean dishes", "DirtyDishes": "Dirty dishes",
	"Rags": "Cloth", "WashLiquid": "Washing-up liquid", "Cupboard": "Glass cupboard", "Cutlery": "Hanging cupboard and cooking tools", "Cabinets": "Lower cabinets",
	"CalendarsKitchenSinkMainview": "Calendar pages on the floor",
	# bathroom
	"Shower": "Bathtub and shower", "ShowerTowels": "Towel", "ShowerInfo": "Shower", "ShowerTools": "Bottles by the shower",
	"ToBathroomRight": "Washbasin side of the bathroom", "ToBathroomLeft": "Bathtub side of the bathroom",
	"ShowerWeird": "Bathtub", "ShowerTowelsWeird": "Towel", "WallLeftWeird": "Wall", "ShowerInfoWeird": "Mannequin",
	"InteractPitFromLeft": "Pit in the floor", "InteractPitFromRight": "Pit in the floor", "InteractPit": "Pit",
	"InteractMirror": "Your reflection", "MirrorSoap": "Soap", "OpenMirror": "Mirror cabinet", "MirrorCabinetEmpty": "Mirror cabinet",
	"PickupMouthwash": "Mouthwash", "PickupToothbrush": "Toothbrush", "PickupToothpaste": "Toothpaste",
	"Mirror": "Mirror", "Towels": "Towels", "TowelsWeird": "Towels", "Cabinet": "Cabinet", "WallWeird": "Wall",
	# the strange corridor
	"CorridorCalendar0Sign": "Calendar page with an arrow", "ForwardToCalendar2": "Further along the corridor",
	"LeftCalendars": "Calendars on the left wall", "RightBooks": "Books on the right", "RightCalendar": "Calendars on the right wall",
	"ReturnToPrevious": "Back", "ForwardToCalendar3": "Over the books", "BooksPile": "Pile of books",
	"ReturnToCalendar1": "Back to the calendars", "ForwardToCalendar4": "Exit door", "MoreBooksClose": "Books close by", "MoreBooksFar": "Books further away",
	"ReturnToCalendar2": "Back over the books", "ForwardToEscapeCalendarBeforeNPCDialogue": "Door at the far end", "ForwardToEscapeCalendar": "Door at the far end",
	"CorridorCalendar4-BShelf": "Bookshelf", "CorridorCalendar4-BDesk": "Desk", "CorridorCalendar4-BPapers": "Papers",
	"InteractNPCFallenCalendar": "Fallen man", "ReturnToCalendar3BeforeNPCDialogue": "Back", "PickUpCalendar": "Calendar page",
	"InteractNPCIdleCalendar": "Stranger at the desk", "ReturnToCalendar3": "Back", "CorridorCalendar9Shelf": "Bookshelf", "CorridorCalendar9Papers": "Papers",
	# attic
	"InvestigateLeft": "Body on the left", "InvestigateRight": "Body on the right", "InvestigateFar": "Body further away", "InvestigateBody": "Body",
	# anywhere
	"Return": "Back", "Forward": "Forward", "Interact": "Look around", "Inspect": "Look at it",
}

# Where the general name would mislead: "scene file/spot".
const EXACT = {
	"BathroomLeftShower/Interact": "Bathtub", "ExploreBathroomLeftShower/Interact": "Bathtub", "BathroomLeftWeirdShower/Interact": "Mannequin",
	"ExploreMainCorridor/Trapdoor": "Ceiling where the trapdoor was",
	"CorridorToKitchenWindowRight/Interact": "Backyard", "ExploreCorridorToKitchenWindowRight/Interact": "House opposite", "ExploreCorridorToKitchenWindowRight/Details": "Neighbourhood", "WeirdCorridorCalendar1Zoom/Inspect": "Calendars",
}

const KINDS = {
	"ia_interact": "inspect", "ia_zoom": "look closer", "ia_pickup": "pick up or use", "ia_no": "blocked",
	"ia_move": "go", "ia_move_left": "go", "ia_move_right": "go", "ia_move_up": "go", "ia_move_down": "go",
}

const ITEMS = {
	"BathroomKey": "bathroom key", "Tool": "hooked pole", "Scissors": "scissors", "Cup": "cup", "Plates": "food for breakfast",
	"Pocketknife": "cutter", "Ladder": "ladder", "Hammer": "hammer", "Ch1ExitKey": "exit key", "CleaningTools": "cleaning tools", "Ch1LockKey": "padlock key",
}

# Buttons that only have a picture on them.
const MENU = {
	"BtnCredits": "Credits", "BtnOptions": "Options", "BtnQuit": "Quit", "BtnNext": "More languages", "BtnPrev": "Previous languages",
	"BtnDlc0": "The Relapse, extra story", "BtnDlc0Locked": "The Relapse, extra story, not unlocked yet", "BtnDlc0ToBuy": "The Relapse, extra story, not installed, opens a notice",
	"BtnDlc1": "The Recall, extra story", "BtnDlc1Locked": "The Recall, extra story, not unlocked yet", "BtnDlc1ToBuy": "The Recall, extra story, not installed, opens a notice",
	"BtnExploreLocked": "Explore mode, not unlocked yet", "BtnChangeLanguage": "Change language", "BtnDeleteSaves": "Delete saves", "BtnMobileCenter": "Achievements",
}

const SCREENS = {
	"LogoWith": "", "Logo": "", "LanguageSelection": "Choose your language.", "MainMenu": "Main menu.",
	"Options": "Options.", "Credits": "Credits.", "Chapters": "Checkpoints.", "Chapters_Dlc0": "Checkpoints of The Relapse.", "Gameplay": "",
}

func screen(name, _mod):
	if name == "MainMenu" and str(ProjectSettings.get_setting("application/config/name")).ends_with("DEMO"):
		return "Main menu of the demo."
	return SCREENS.get(name, "")

func spot(name, room):
	if room and room.to_lower().begins_with("dlc0") and relapse:
		var n = relapse.spot(name, room)
		if n != "":
			return n
	if room and room.begins_with("ES1_") and recall:
		var r = recall.spot(name, room)
		if r != "":
			return r
	if room and EXACT.has(room + "/" + name):
		return EXACT[room + "/" + name]
	if SPOTS.has(name):
		return SPOTS[name]
	return name.capitalize()

func item(name):
	return ITEMS.get(name, name.capitalize().to_lower())

func kind(button):
	if button.name == "HiddenCalendar":
		return "pick up"
	if not button.icon:
		return "inspect"
	return KINDS.get(button.icon.resource_path.get_file().get_basename(), "inspect")

func speaker(colour, _room):
	return {"#91DD80": "Boy with the hood", "#D12B2E": "Hooded figure",
		"#747FFF": "Young man", "#B5AE4A": "Man in the yellow coat", "#E1BD73": "Woman with pink hair"}.get(colour, "Someone else")

func is_volume(b):
	return b != null and is_instance_valid(b) and (b.name.ends_with("VolumeDown") or b.name.ends_with("VolumeUp"))

func volume_partner(b, step):
	if not is_volume(b):
		return null
	var wanted = b.name.replace("VolumeDown", "Volume").replace("VolumeUp", "Volume") + ("Up" if step > 0 else "Down")
	return b.get_parent().get_node_or_null(wanted)

func _volume(b):
	var on = 0
	var all = 0
	for c in b.get_parent().get_node("HBoxContainer").get_children():
		if c is TextureRect:
			if c.visible:
				all += 1
			if c.visible and c.texture and c.texture.resource_path.get_file().begins_with("volume_indicator_on"):
				on += 1
	return [on, all]

func volume_text(b):
	var v = _volume(b)
	return tr("options_music" if b.name.begins_with("Music") else "options_sfx") + " " + str(v[0]) + " of " + str(v[1])

func button(b, room, scene, mod):
	if room and room.has_node("InteractAreas") and room.get_node("InteractAreas").is_a_parent_of(b):
		if b.name == "Sink":
			for o in mod._overlays:
				if o.find("kitchen_scissors") >= 0:
					return "Scissors in the sink"
		if b.name == "Frame" and mod._picture.ends_with("_22_5_1.png"):
			return "Hole in the painting"
		return spot(b.name, room.filename.get_file().get_basename())
	if b.name == "BtnWishlist" and room:
		return "Wishlist the new game 7 Days To Think About It, opens its store page"
	if b.name in ["BtnWishlist", "BtnDiscuss"]: # only in the demo's main menu
		return mod.plain(mod.tr(b.text)).trim_suffix("!") + (", opens the store page" if b.name == "BtnWishlist" else ", opens a web page")
	if b.name == "BtnEnglish":
		return "English" # the game's own text has stray Japanese letters after it
	if is_volume(b):
		var v = _volume(b)
		var what = tr("options_music") if b.name.begins_with("Music") else tr("options_sfx")
		return what + " " + ("down" if b.name.ends_with("Down") else "up") + ", now " + str(v[0]) + " of " + str(v[1])
	if b.name.begins_with("BtnChapter") and scene and scene.name.begins_with("Chapters"):
		return ("Checkpoint " + tr(b.text)) if not b.text.strip_edges() in ["", "???"] else "Checkpoint not reached yet"
	if b.name.ends_with("Toggle"):
		var label = b.get_parent().get_node_or_null("Label" + b.name.trim_prefix("Btn"))
		return (tr(label.text) if label else b.name.capitalize()) + ", " + ("on" if b.pressed else "off")
	if scene and scene.name == "Credits" and b.name in ["BtnNext", "BtnPrev"]:
		return "Next page" if b.name == "BtnNext" else "Previous page"
	if MENU.has(b.name) and (b.text.strip_edges() in ["", "???"]):
		return MENU[b.name]
	if b.has_node("DLCStatus"):
		# coloured squares: is an extra story translated into this language?
		var lacks = []
		for i in 2:
			var mark = b.get_node_or_null(["DLCStatus", "DLCStatus2"][i])
			if mark and mark.texture and mark.texture.resource_path.ends_with("status_no.png"):
				lacks.append(["The Relapse", "The Recall"][i])
		var lang = "English" if b.name == "BtnEnglish" else b.text
		return lang + ("" if lacks.empty() else ", not for " + " and ".join(PoolStringArray(lacks)))
	if b.text.strip_edges() != "":
		return mod.plain(tr(b.text))
	return b.name.trim_prefix("Btn").capitalize()
