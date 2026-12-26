extends Reference
# What the pictures of The Recall show, by picture file name.
# The projector asks whether something looked like that in the house, so both sides
# are described with the same exact details, and nothing here says what the answer is.

const FLASH = "The writing on the paper changes again and again in big black letters: Yes. Who am I? Choice. Forget it. You must choose. No. Memory. Is this real?"
const TAPE = "The pictures on the television change by themselves, over and over: a long corridor in a strange house. A bedroom with a desk and a colourful painting of a face. A blue bathroom where a huge white grinning face looks out of the shower. A kitchen with a table and an open fridge. A dark floor with a video recorder and two tapes."
const TAPE_CLOSE = "The television, closer. The same pictures keep changing on it: corridor, bedroom, grinning face in the shower, kitchen, recorder with two tapes."

const P = {
	# at home, with the old tapes
	"ES1_Intro_0": "Your hand takes a brown wooden box from the bottom of a wardrobe. Shirts and trousers hang above it.",
	"ES1_Intro_1": "You kneel on a green rug and lift the lid off the box: short pink hair, freckles, a blue striped shirt, white trousers. A teddy bear's head sticks out of the box.",
	"ES1_Intro_2": "Inside the box: a teddy bear, a tennis ball, some photos, and black video tapes. The labels say Summer, Holiday and 2025.",
	"ES1_Intro_2_0": "Your hand holds up a video tape. Its label says only: three question marks.",
	"ES1_Intro_3": "An old television stands on a video recorder. The screen is dark. Three video tapes lie in front of it: Video 1 and Video 2 on top, and one labelled Memory partly under them.",
	"ES1_Intro_3_0": "The television shows you at your graduation: a dark jacket, a laurel wreath with red ribbons on your head, a big smile and confetti all around. The tapes Video 2 and Memory still lie there.",
	"ES1_Intro_3_0_B": "The television shows tall city buildings under a blue sky with white clouds. The tapes Video 1 and Memory still lie there.",
	"ES1_Intro_3_1": "The television shows you at your graduation: a dark jacket, a laurel wreath with red ribbons on your head, a big smile and confetti all around. Only the tape Memory is left.",
	"ES1_Intro_3_1_B": "The television shows tall city buildings under a blue sky with white clouds. Only the tape Memory is left.",
	"ES1_Intro_3_2_0": TAPE,
	"ES1_Intro_3_2_1": TAPE,
	"ES1_Intro_3_2_2": TAPE,
	"ES1_Intro_3_2_3": TAPE,
	"ES1_Intro_3_2_4": TAPE,
	"ES1_Intro_4_0": TAPE_CLOSE,
	"ES1_Intro_4_1": TAPE_CLOSE,
	"ES1_Intro_4_2": TAPE_CLOSE,
	"ES1_Intro_4_3": TAPE_CLOSE,
	"ES1_Intro_4_4": TAPE_CLOSE,
	"ES1_Intro_5": "You hold the remote control. Your eyes are wide and sweat runs down your face.",

	# the strange house
	"ES1_HouseCorridorBack": "The near end of the corridor. A brown door with a golden handle is on the left. Cardboard packages, smeared with red, are piled up under a window.",
	"ES1_HouseCorridorScary_0": "The long corridor of the house, empty and quiet.",
	"ES1_HouseCorridorScary_1": "At the far end a black figure with a glowing red face appears and runs towards you.",
	"ES1_HouseCorridorScary_2": "The figure is right in front of you: a black hood, a red and orange grinning face, a chest smeared with blood, and a bloody knife raised in its hand.",
	"ES1_HouseCorridor": "A long corridor with pale striped wallpaper, a wooden floor and a dark ceiling. A brown door is close by on the left. Behind it are a window with something red on it and a shelf. At the far end are another window and a plant, and on the right are a painting and a second door.",
	"ES1_HouseCorridorWindow": "A window with a wooden frame. Outside are the outlines of tall city buildings. A red handprint runs down the left pane. The right pane is clean.",
	"ES1_HouseCorridor1": "Further along the corridor. On the left is a shelf with two photos, and behind it something grey is scribbled on the wall. At the end are a window and a plant. On the right are a painting in a golden frame and a brown door.",
	"ES1_HouseCorridor1Face": "The striped wall. A square face is scribbled on it in grey: two pale eyes and a pale, open mouth.",
	"ES1_HouseCorridor1Painting": "A painting in a wide golden frame: a row of reddish brown trees by dark water, under a cloudy sky.",
	"ES1_HouseCorridorPhotos": "The shelf with two framed photos. The left one shows a black cat with green eyes on a yellow background. The right one shows people in pink and purple colours.",
	"ES1_HouseBedroomLeft": "The bedroom. An empty, made bed stands along the wall, with a blanket in green, blue and dark stripes. On the bedside table next to it lies something black.",
	"ES1_HouseBathroomBedside": "A small wooden bedside table next to the bed. A black video tape lies on it.",
	"ES1_HouseBathroomWardrobe": "Another corner of the bedroom. A tall, dark brown wardrobe stands next to a small light shelf with an unusual shape. A green rug is on the floor.",
	"ES1_HouseBedroomRight": "The desk side of the bedroom. A laptop with a bright screen and some papers are on the desk, with a black office chair in front. A window is on the left, and part of a purple painting shows on the right.",
	"ES1_HouseBathroomLeft": "The shower side of the blue bathroom. The curtain is half open. From behind it looks a huge white face with black eyes and a wide grin. A mat lies in front of the shower.",
	"ES1_HouseBathroomRight": "The sink side of a blue bathroom. A white sink on a wooden cabinet stands under a mirror, and a window is on the left. A blue rug lies on the floor. In the right corner everything is smeared with blood.",
	"ES1_HouseBathroomToilet": "The toilet, with a towel stand on its left. The seat is covered in blood, two eyeballs with green irises lie on it, and white teeth stick out along the front. It looks like a face. Blood is spread over the floor.",
	"ES1_HouseKitchenCorridor": "A large kitchen. On the left is a table with chairs, and someone lies on it. A brown door is straight ahead. On the right a bag hangs from a row of hooks, and blood runs down the wall next to it.",
	"ES1_HouseKitchenLeft": "The kitchen side. The fridge on the left stands open. Along the wall are wooden cupboards, a sink and a worktop. On the right is the table, with someone lying on it in blood.",
	"ES1_HouseKitchenTable": "The kitchen table. A body in a dark red checked shirt and blue trousers lies across it, face down, with several knives in its back. Blood spreads over the table. Next to it stands a white mug. A window is behind the table.",
	"ES1_HouseKitchenRight": "The wall with a row of four hooks. A brown leather bag hangs from the first one. Next to it blood runs down the wall to the floor.",
	"ES1_HouseExitDoor": "The brown door out of the kitchen, closed, with a golden handle on the left.",

	# the room with the question
	"ES1_QuestionRoomLeft": "The projector side of the dark room. A projector stands on a small table on the right. By the wall, between piles of video tapes, a man in a yellow coat and a dark hat stands without moving.",
	"ES1_QuestionRoomHim": "The man stands in the dark next to heaps of video tapes. A hat is pulled low over his messy hair, and his collar hides his mouth. He stares at you.",
	"ES1_QuestionRoomRight": "The door side of a dark room. A door is at the back, in the dark. On the wall to the right, heavy chains with padlocks cover something.",
	"ES1_QuestionRoomRightAfterAnswer": "The door side of the room. The door at the back is lit now. On the wall to the right are the heavy chains with padlocks.",
	"ES1_QuestionRoomChains": "The wall with the chains. They run in all directions like a star, held by many golden padlocks, and cover a light switch in the middle. Above it is written: Truth, with an arrow pointing at the switch. A window is on the left.",
	"ES1_QuestionRoomProjector": "The projector shows the window in the corridor, with a red handprint on the left pane. The right pane is clean, and beside the window is the edge of the shelf. Above the picture is written: Do you remember? Arrows point at it from all sides. On the floor are a video recorder and two tapes.",
	"ES1_QuestionRoomProjector1": "The projector shows the striped wall, with a square face scribbled on it in grey. It has two pale eyes and a pale, open mouth. Above the picture is written: Do you remember? Arrows point at it from all sides. On the floor are a video recorder and two tapes.",
	"ES1_QuestionRoomProjector2": "The projector shows the bed with the striped blanket, and an orange toy cat with a red heart on its chest sitting on it. Above the picture is written: Do you remember? Arrows point at it from all sides. On the floor are a video recorder and two tapes.",
	"ES1_QuestionRoomProjector3": "The projector shows the kitchen table, clean, with only a white plate and a mug on it. Chairs stand around it. Above the picture is written: Do you remember? Arrows point at it from all sides. On the floor are a video recorder and two tapes.",
	"ES1_QuestionRoomProjector4": "The projector shows the toilet with the towel stand on its left, all white and clean. Above the picture is written: Do you remember? Arrows point at it from all sides. On the floor are a video recorder and two tapes.",
	"ES1_QuestionRoomVHS": "The video recorder on the floor, with two tapes in front of it. The left one says Yes, the right one says No.",
	"answer_process_0": FLASH, "answer_process_1": FLASH, "answer_process_2": FLASH, "answer_process_3": FLASH, "answer_process_4": FLASH,
	"answer_process_5": FLASH, "answer_process_6": FLASH, "answer_process_7": FLASH, "answer_process_8": FLASH,
	"answer_right_0": "On the paper is written: Correct.",
	"answer_wrong_0": "On the paper is written: Forgotten. Blood is splashed all over it.",

	# the end
	"ES1_Ending_Part2": "The man in the yellow coat stands in front of the projector, very close. Under his dark hat his eyes are wide open, white and tired.",
	"ES1_Ending_Final_Bg": "A bright yellow background. Things from the house float through the air: the tapes Yes and No, a laptop, books, a fridge, a bed with a teddy bear, a clock showing 12:00, a wardrobe, chairs, spilled coffee, clothes, plants, notes and birds.",
}

# People drawn over a picture. Read only the first time you see them like that.
const O = {
	"ES1_Intro_9_Char": "You stand there with a hand raised to your chest and look around uneasily.",
	"ES1_HouseCorridorScary_3": "You stare in shock and hold both hands in front of your mouth.",
	"ES1_HouseCorridorScary_4": "A hand grabs you by the wrist.",
	"ES1_HouseBedroomGuyPose1": "A young man with messy dark brown hair and shadows under his eyes. He wears a dark blue shirt with a yellow triangle and holds up both hands to calm you.",
	"ES1_HouseBedroomGuyPose2": "The young man looks aside and moves one hand as he talks.",
	"ES1_HouseBeforeKitchen1": "You and the young man peek around the corner of the wall. You are sweating.",
	"ES1_HouseBeforeKitchen3": "Three people stand in the kitchen: the stranger from behind, eating something yellow, the woman with the long pink hair, arms crossed, and the head of the boy with the hood behind the table.",
	"ES1_HouseBeforeKitchenCm": "The stranger: black and pink hair, a black shirt, black gloves. He grins, waves at you and holds a piece of cheese.",
	"ES1_HouseBeforeKitchenGirl": "The woman with long pink hair, two white hair clips, a brown striped jacket and a yellow bag. She looks impatient.",
	"ES1_HouseBeforeKitchenStudent": "The boy with the grey hood and the brown jacket. He smiles shyly and waves.",
	"ES1_HouseBeforeKitchenBoth": "You laugh with your eyes closed, a little embarrassed. The young man next to you shrugs and looks confused.",
	"ES1_HouseCorridor1Painting_Cm1": "The stranger grins and points a thumb at himself.",
	"ES1_HouseCorridor1Painting_Cm2": "The stranger proudly holds up a drawing: three scribbled trees like a child's, under a yellow sun.",
	"ES1_HouseQuestionRoomVHSGuy": "The man: a dark hat, messy hair, wide pale eyes, and a yellow coat closed up to his nose.",
	"ES1_Ending": "You and the young man from behind, looking down the corridor.",
}
