extends Reference
# Spoken names for the spots in The Recall.

const EXACT = {
	"ES1_IntroInteractive/VHS1": "Tape: Video 1", "ES1_IntroInteractive/VHS2": "Tape: Video 2", "ES1_IntroInteractive/VHSMemory": "Tape: Memory", "ES1_IntroInteractive/TV": "Television and recorder",
	"ES1_HouseCorridor/Forward": "Further along the corridor", "ES1_HouseCorridor/House": "Walls", "ES1_HouseCorridor/Bedroom": "Door on the left", "ES1_HouseCorridor/Window": "Window",
	"ES1_HouseCorridor1/Forward": "Kitchen", "ES1_HouseCorridor1/Bathroom": "Door on the right", "ES1_HouseCorridor1/Photos": "Photos on the shelf", "ES1_HouseCorridor1/Face": "Scribble on the wall", "ES1_HouseCorridor1/Painting": "Painting",
	"ES1_HouseCorridor1Face/Face": "Scribbled face", "ES1_HouseCorridor1Photos/Photo0": "Photo on the left", "ES1_HouseCorridor1Photos/Photo1": "Photo on the right",
	"ES1_HouseCorridorBack/Packages": "Packages", "ES1_HouseCorridorBack/Door": "Door", "ES1_HouseCorridorBack/Back": "Along the corridor",
	"ES1_HouseBathroomLeft/Right": "Sink side of the bathroom", "ES1_HouseBathroomLeft/Face": "Face in the shower",
	"ES1_HouseBathroomRight/Left": "Shower side of the bathroom", "ES1_HouseBathroomRight/Sink": "Sink and mirror", "ES1_HouseBathroomRight/Toilet": "Corner with the blood", "ES1_HouseBathroomToilet/Toilet": "Toilet",
	"ES1_HouseBedroomBedside/VHS": "Video tape",
	"ES1_HouseBedroomLeft/Right": "Desk side of the bedroom", "ES1_HouseBedroomLeft/Left": "Wardrobe side of the bedroom", "ES1_HouseBedroomLeft/Bedside": "Bedside table",
	"ES1_HouseBedroomRight/Left": "Bed side of the bedroom", "ES1_HouseBedroomRight/Desk": "Desk and laptop",
	"ES1_HouseBedroomWardrobe/Right": "Bed side of the bedroom", "ES1_HouseBedroomWardrobe/Furniture": "Small shelf",
	"ES1_HouseKitchenCorridor/Exit": "Door straight ahead", "ES1_HouseKitchenCorridor/MoveToKitchenLeft": "Table and fridge", "ES1_HouseKitchenCorridor/MoveToKitchenRight": "Bag and blood on the wall",
	"ES1_HouseKitchenLeft/Kitchen": "Cupboards and worktop", "ES1_HouseKitchenLeftTable/Table": "Body on the table", "ES1_HouseKitchenRight/Bag": "Bag", "ES1_HouseKitchenRight/Blood": "Blood on the wall",
	"ES1_HouseExitDoor/Exit": "Leave through the door",
	"ES1_QuestionRoomLeft/Right": "Door side of the room", "ES1_QuestionRoomLeft/ToProjector": "To the picture on the wall", "ES1_QuestionRoomLeft/Projector": "Projector", "ES1_QuestionRoomLeft/Him": "Man in the yellow coat",
	"ES1_QuestionRoomRight/Left": "Projector side of the room", "ES1_QuestionRoomRight/Exit": "Door", "ES1_QuestionRoomRight/ChainsWindow": "Wall with the chains",
	"ES1_QuestionRoomChains/Chains": "Chains", "ES1_QuestionRoomHim/Him": "Man in the yellow coat",
	"ES1_QuestionRoomProjector/Projector": "Picture", "ES1_QuestionRoomProjector/ToVHS": "Tapes and recorder",
	"ES1_QuestionRoomVHS/VHSYes": "Tape: Yes", "ES1_QuestionRoomVHS/VHSNo": "Tape: No",
}

func spot(name, room):
	room = room.replace("AfterAnswer", "")
	for n in ["1", "2", "3", "4"]:
		room = room.replace("Projector" + n, "Projector")
	return EXACT.get(room + "/" + name, "")
