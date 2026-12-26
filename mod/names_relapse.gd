extends Reference
# Spoken names for The Relapse: "scene file/spot", or the spot alone.

const SPOTS = {
	"HiddenCalendar": "Calendar, half hidden", "Back": "Back", "Left": "Left side", "Right": "Right side",
	"No": "Blocked", "Forward": "Forward", "Label": "Door sign", "LockKey": "Yellow key", "Action": "Act",
	"Paper0": "Paper", "Paper1": "Paper", "Paper2": "Paper", "People": "People", "Note": "Note", "Note2": "Other note",
}

const EXACT = {
	"Dlc0_C1_1/Forward": "Along the corridor", "Dlc0_C1_1/HerHome": "Your front door", "Dlc0_C1_1/OtherHomes": "Neighbours' door",
	"Dlc0_C1_2/Forward": "Lift and stairs", "Dlc0_C1_2/RoomGuy": "Neighbour's door", "Dlc0_C1_2/Window": "Window",
	"Dlc0_C1_3_1/IDCard": "Yellow card on the floor", "Dlc0_C1_3_1/Room": "Open door", "Dlc0_C1_3_1/Forward": "Lift and stairs",
	"Dlc0_C1_3_2/IDCardDetail": "Student card",
	"Dlc0_C1_3_Room/RoomDesk": "Desk", "Dlc0_C1_3_Room/RoomBed": "Bed", "Dlc0_C1_3_Room/RoomGeneral": "Mess on the floor",
	"Dlc0_C1_4/Forward": "Stairs", "Dlc0_C1_4/LiftBlocked": "Lift",
	"Dlc0_C1_5/Forward": "Down the stairs", "Dlc0_C1_5/DetailF1": "Floor sign",
	"Dlc0_C1_6/Forward": "Down the stairs", "Dlc0_C1_6/DetailG": "Floor sign",
	"Dlc0_C1_7/LiftG": "Lift", "Dlc0_C1_7/Forward": "Reception",
	"Dlc0_C1_8/ReceptionGuy": "Receptionist", "Dlc0_C1_8/Board": "Notice board", "Dlc0_C1_8/Forward": "Exit",
	"Dlc0_C1_8_Board/Paper0": "Blue paper", "Dlc0_C1_8_Board/Paper1": "White paper with red text", "Dlc0_C1_8_Board/Paper2": "Orange paper",
	"Dlc0_C1_9/Forward": "Outside", "Dlc0_C1_10/Bus": "Bus", "Dlc0_C1_10/Forward": "To the bus", "Dlc0_C1_11/EnterCar": "Bus door",
	"Dlc0_C1_15/SignBad": "Smeared sign", "Dlc0_C1_15/Forward": "Down the stairs", "Dlc0_C1_15/Back": "Up the stairs",
	"Dlc0_C1_15_1/Inspect": "Figures behind the grate",
	"Dlc0_C1_16/Lift": "Lift", "Dlc0_C1_16/Forward": "Reception",
	"Dlc0_C1_17/Forward": "Exit", "Dlc0_C1_17/Reception": "Receptionist", "Dlc0_C1_17/Window": "Figures at the window", "Dlc0_C1_17/Board": "Notice board",
	"Dlc0_C1_17_Board/Paper0": "Paper with eyes", "Dlc0_C1_17_Board/Paper1": "Pale blue paper", "Dlc0_C1_17_Board/Paper2": "Dark paper",
	"Dlc0_C1_18/Forward": "Down the stairs", "Dlc0_C1_19/Forward": "Down the stairs", "Dlc0_C1_20/Forward": "Down the stairs",
	"Dlc0_C1_19/WallText0": "Writing on the wall", "Dlc0_C1_19/WallText1": "Red colour of the writing", "Dlc0_C1_20/BooksWithArrow": "Books on the wall",
	"Dlc0_C1_21/Forward": "Under the press", "Dlc0_C1_21/Trap": "Press",
	"Dlc0_C1_22/LeftRoom": "Break room", "Dlc0_C1_22/RightRoom": "Double door on the right", "Dlc0_C1_22/ExitSection": "End of the corridor",
	"Dlc0_C1_22_1/Forward": "Through the door",
	"Dlc0_C1_22_2/Enter": "Into the break room", "Dlc0_C1_22_2_Blocked/Enter": "Boarded-up door",
	"Dlc0_C1_22_2_1/Pool": "Pool table", "Dlc0_C1_22_2_1/Window": "Window with eyes", "Dlc0_C1_22_2_1/Shelf": "Shelf with games", "Dlc0_C1_22_2_1/Right": "Television side of the room",
	"Dlc0_C1_22_2_1_Window/Detail0": "Eyes", "Dlc0_C1_22_2_1_Window/Detail1": "Swirls",
	"Dlc0_C1_22_2_2/TV": "Television", "Dlc0_C1_22_2_2/Wall": "Wall around the television", "Dlc0_C1_22_2_2/Left": "Pool table side of the room", "Dlc0_C1_22_2_2_1/TVZoom": "Television screen",
	"Dlc0_C1_22_3/Left": "Grey door on the left", "Dlc0_C1_22_3/Right": "Painting on the right", "Dlc0_C1_22_3/Exit": "Exit with chains", "Dlc0_C1_22_3/WallText": "Writing on the wall",
	"Dlc0_C1_22_3_Exit/ExitLock": "Padlock", "Dlc0_C1_22_4/Door": "Door",
	"Dlc0_C1_22_5/FrameLabel": "Label", "Dlc0_C1_22_5/Frame": "Painting",
	"Dlc0_C1_22_5_1/Broom": "Broom", "Dlc0_C1_22_5_1/Item0": "Things on the shelf", "Dlc0_C1_22_5_1/Item1": "Boxes on the shelf",
	"Dlc0_C1_22_5_1_Right/Item2": "Drawers and papers", "Dlc0_C1_22_5_1_Right/Ladder": "Ladder",
	"Dlc0_C1_23/LightSwitch": "Light switch", "Dlc0_C1_23/Hole": "Hole in the floor", "Dlc0_C1_23/Desk": "Desk on the far side",
	"Dlc0_C1_23_2/Cage": "Chained man", "Dlc0_C1_23_2/Lock": "Padlock", "Dlc0_C1_23_2_CageOpen/Cage": "Chained man", "Dlc0_C1_23_2_CageOpen/Lock": "Open padlock",
	"Dlc0_C1_23_2_CageOpen/PocketKnife": "Cutter", "Dlc0_C1_23_2_CageOpen/Book": "Book",
	"Dlc0_C1_24/Forward": "Over the ladder to the desk", "Dlc0_C1_24/HoleDeep": "Pit",
	"Dlc0_C1_25/Hammer": "Hammer", "Dlc0_C1_25/Guy": "Person under the books",
	"Dlc0_C1_26/Key": "Key on the string", "Dlc0_C1_26/Right": "Other side of the room", "Dlc0_C1_26_1/Left": "Tunnel side of the room", "Dlc0_C1_26_2/Right": "Door side of the room",
	"Dlc0_C1_26_1/Chair": "Chair", "Dlc0_C1_26_1/Cabinet1": "Push the cabinet", "Dlc0_C1_26_1/Cabinet2": "Push the cabinet",
	"Dlc0_C1_26_1/Wardrobe1": "String on the wardrobe", "Dlc0_C1_26_1/Wardrobe2": "String on the wardrobe", "Dlc0_C1_26_1/Wardrobe3": "Push the wardrobe", "Dlc0_C1_26_1/Wardrobe4": "Push the wardrobe",
	"Dlc0_C1_26_1/Door": "Door, way out",
	"Dlc0_C1_27/Left": "Left, where the arrow points", "Dlc0_C1_27/Right": "Right, the dark way", "Dlc0_C1_27/Text": "Writing on the wall", "Dlc0_C1_27_Secret/Her": "Girl",
	"Dlc0_C1_28/CompleteDark": "Darkness ahead", "Dlc0_C1_29/Exit": "Exit door", "Dlc0_C1_29/Forward": "To the exit",
	"Dlc0_C1_30_AfterCutscene/Forward": "Run", "Dlc0_C1_30_AfterCutscene_1/Forward": "Run", "Dlc0_C1_31/Forward": "Run",
	"Dlc0_C2_1/BackExit": "Back exit of the building", "Dlc0_C2_1/Left": "Left", "Dlc0_C2_2/Stairs": "Up the steps", "Dlc0_C2_2/BackStairs": "Steps",
	"Dlc0_C2_3/Left": "Around the building", "Dlc0_C2_3/Backyard": "Garden", "Dlc0_C2_3/Tree": "Tree",
	"Dlc0_C2_4/Taxi": "To the taxi", "Dlc0_C2_4/View": "Street", "Dlc0_C2_5/Taxi": "Get into the taxi", "Dlc0_C2_5/View1": "Taxi",
	"Dlc0_C3_1/University": "University", "Dlc0_C3_1/Forward": "To the entrance",
	"Dlc0_C3_2/Forward": "Go inside", "Dlc0_C3_2/Door": "Green door", "Dlc0_C3_2/Left": "Path on the left", "Dlc0_C3_2/Right": "Path on the right",
	"Dlc0_C3_2_Left/Classroom": "Classroom behind the window", "Dlc0_C3_2_Right/Detail": "Study rooms behind the windows",
	"Dlc0_C3_3/LookUp": "Look up", "Dlc0_C3_3/Forward": "End of the corridor", "Dlc0_C3_3/ClassroomsLeft": "Classroom on the left", "Dlc0_C3_3/ClassroomsRight": "Classroom on the right",
	"Dlc0_C3_3/Left": "Left corridor", "Dlc0_C3_3/Right": "Right corridor", "Dlc0_C3_3_LookUp/People": "Figures at the window",
	"Dlc0_C3_3_L/Left": "Door on the left, tied shut", "Dlc0_C3_3_L/Right": "Door on the right", "Dlc0_C3_3_L/CorridorDetail": "Dark end of the corridor",
	"Dlc0_C3_3_R/Left": "Open door on the left", "Dlc0_C3_3_R/Right": "Door on the right, with a note", "Dlc0_C3_3_R/CorridorDetail": "End of the corridor",
	"Dlc0_C3_3_Room_E/Inside": "Into the room", "Dlc0_C3_3_Room_E_Inside_L/CleaningTools": "Low table", "Dlc0_C3_3_Room_E_Inside_L/Room": "Empty room",
	"Dlc0_C3_3_Room_E_Inside_R/Whiteboard": "Board", "Dlc0_C3_3_Room_R/Door": "Door", "Dlc0_C3_3_Room_T/Door": "Door", "Dlc0_C3_3_Room_S/DoorBlocked": "Door tied shut",
	"Dlc0_C3_4/Door": "Door", "Dlc0_C3_4/WallText": "Writing on the wall", "Dlc0_C3_4/Btn1": "Button 1", "Dlc0_C3_4/Btn2": "Button 2", "Dlc0_C3_4/Btn3": "Button 3", "Dlc0_C3_4/Btn4": "Button 4",
	"Dlc0_C3_5/Stairs": "Stairs", "Dlc0_C3_5_L/Room": "Open door", "Dlc0_C3_5_L/Corridor": "Dark corridor", "Dlc0_C3_5_L_Room/Enter": "Into the room",
	"Dlc0_C3_5_R/Room": "White door", "Dlc0_C3_5_R/Exit": "Exit", "Dlc0_C3_5_R_Room/Room": "Door",
	"Dlc0_C3_29/Forward": "To room A1", "Dlc0_C3_29/Detail": "Red wall and chains", "Dlc0_C3_29/Detail1": "Room A1",
	"Dlc0_C3_48/Escape": "Run away to room A1", "Dlc0_C3_48/HelpHim": "Help the stranger",
	"Dlc0_FCS_2/RemoveWood0": "Pull off a wooden bar", "Dlc0_FCS_2/RemoveWood1": "Pull off a wooden bar",
	"Dlc0_UCS_4/Bookshelf0": "Push the bookshelf", "Dlc0_UCS_4/Bookshelf1": "Push the bookshelf",
	"Dlc0_BE_0/ToKitchen": "To the kitchen", "Dlc0_BE_0/Bedroom": "Bedroom", "Dlc0_BE_0/Bathroom": "Bathroom", "Dlc0_BE_0/Hall": "Front door",
	"Dlc0_BE_8/Kitchen": "Kitchen", "Dlc0_BE_11/NoDoor": "Where the kitchen door was",
	"Dlc0_BE_12/Door": "Open the door", "Dlc0_BE_12/BedroomDoor": "Bedroom door", "Dlc0_BE_14/Door": "Front door", "Dlc0_BE_14/Hole": "Peephole", "Dlc0_BE_15/Enemy": "Face outside",
	"Dlc0_BE_16/ToKitchen": "Where the way to the kitchen was", "Dlc0_BE_16/Bedroom": "Where the bedroom was", "Dlc0_BE_16/Bathroom": "Bathroom", "Dlc0_BE_16/Hall": "Front door",
	"Dlc0_BE_18/BathroomDoor": "Open the door", "Dlc0_BE_18/Bathroom": "Bathroom door",
	"Dlc0_Extra_1/Place": "Corridor", "Dlc0_Extra_3/ExamClose": "Corridor", "Dlc0_Extra_3/Forward": "To the exam room",
	"Dlc0_GE_5/Room": "Desks", "Dlc0_GE_6/Forward": "To the empty desk", "Dlc0_GE_6/Desk": "Empty desk", "Dlc0_GE_7/Forward": "Start the exam", "Dlc0_GE_7/HerDesk": "Your desk",
	"Dlc0_GE_11/Empty": "Empty table",
	"Dlc0_TE_5/Action": "Dodge the knife", "Dlc0_TE_7/Action": "Defend yourself", "Dlc0_TE_9/Action": "Grab the scissors", "Dlc0_TE_11/Action": "Stab with the scissors", "Dlc0_TE_27/Action": "Help the stranger",
	"Dlc0_TE_39/Room": "Desks", "Dlc0_TE_39/Forward": "To the empty desk", "Dlc0_TE_39_1/Forward": "To the empty desk", "Dlc0_TE_40/Forward": "Start the exam", "Dlc0_TE_40/HerDesk": "Your desk",
	"Dlc0_TE_44/Guy": "Boy with the hood",
}

# Rooms where every second counts: short names, and pictures in one sentence.
func is_chase(room):
	return (room.begins_with("Dlc0_FCS_") or room.begins_with("Dlc0_UCS_") or room == "Dlc0_C3_28") and not room.ends_with("Death")

func spot(name, room):
	if EXACT.has(room + "/" + name):
		return EXACT[room + "/" + name]
	if name.begins_with("No") and name.substr(2).is_valid_integer() or name == "No":
		return "Blocked"
	if is_chase(room) and name == "Forward":
		return "Way out"
	return SPOTS.get(name, "")
