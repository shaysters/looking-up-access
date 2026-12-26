extends Reference

var relapse = null # pictures_relapse.gd
var recall = null # pictures_recall.gd
# What the pictures show, by picture file name. Checked against the pictures one by one.

const P = {
	# waking up
	"introduction_0": "Darkness.",
	"introduction_1": "In the dark, the faint outline of a young man with messy hair. He grins widely.",
	"introduction_2": "Darkness again.",
	"introduction_3": "Close up of you in bed under a pink blanket, messy hair over your face, your eye closed.",
	"introduction_4": "Your eye opens.",
	"introduction_5": "You sit up in bed in pink pyjamas.",
	"introduction_6": "You sit on the edge of the bed, feet in loose socks touching the floor.",
	# bedroom
	"bedroombed": "Your bedroom, in pale pink, blue and dark purple. An unmade bed under a window with a view of trees. A painting hangs on the right wall. On the nightstand stands a framed photo, and a newspaper lies on the floor.",
	"bedroomdesk_empty": "Your desk by the window. On it are a pile of books, a plant, a pencil case and a bottle of water. Above it, a chart of the human brain and notes are pinned to the wall, under a shelf with books and a box. The wardrobe is on the right.",
	"BedroomDesk_window": "The view from the bedroom window: a pink sky with blue clouds, two trees, and small figures of children by a swing.",
	"BedroomDesk_window_nopeople": "The view from the bedroom window: a pink sky, two trees and a swing. The park is empty.",
	"bathroom_desk_wardrobe_opened_empty": "Inside the wardrobe. Clothes hang at the top, and a pile of folded clothes lies at the bottom right.",
	# the hand at the window
	"storyboard_weird_window_0": "The same view, but a black gloved hand grips the windowsill from outside.",
	"storyboard_weird_window_1": "The young man with messy dark hair is right outside the window. His cheeks are smudged. He grins and waves a gloved hand.",
	"storyboard_weird_window_2": "He stops smiling. His hand is still raised.",
	"storyboard_weird_window_3": "He laughs with his eyes closed and points up with one finger.",
	"storyboard_weird_window_4": "He lowers his finger and gives you a small smile.",
	"storyboard_weird_window_5": "He is gone. Only the empty park is left.",
	# main corridor and hall
	"maincorridor": "The main corridor. The bedroom door is on the left. A long carpet leads to the front door at the far end. On the right are a small table, a tall plant, pictures and boxes. There is a trapdoor in the ceiling.",
	"maincorridor_water": "The main corridor is flooded. Water swirls over the floor around the furniture and the boxes. The trapdoor is above you in the ceiling.",
	"maincorridor_trapdoor_closed": "Looking up at the closed trapdoor in the ceiling. It has a small latch with a slot.",
	"maincorridor_trapdoor_opened": "The trapdoor is open. A folding staircase with handrails leads up into darkness.",
	"hall": "The front door, with a peephole and a letterbox stuffed with newspapers. A dark coat hangs on the left, and an umbrella stands on the right.",
	"bathroom_door_locked": "The bathroom door, closed. A sign on it says: Toilet.",
	"bathroom_door_unlocked": "The bathroom door stands slightly open. The sign on it says: Toilet.",
	# corridor to the kitchen
	"corridorToKitchen_weirdWater0": "The corridor to the kitchen, with a dark carpet and a hanging lamp. A plant and a chest of drawers with a lamp are on the left. On the right are a window, a painting and boxes. The kitchen door is at the far end.",
	"corridorToKitchen_weirdWater1": "The same corridor. The window glass on the right begins to crack.",
	"corridorToKitchen_weirdWater2": "Water bursts through the window and splashes onto the carpet.",
	"corridorToKitchen_weirdWater3": "Water pours in through the broken window and floods the corridor.",
	"windowcourtyard": "The view from the corridor window: a house opposite, with shutters and a balcony of flowers. The dark outline of a person stands in one of its windows.",
	"windowcourtyard_nonpc": "The view from the corridor window: the house opposite, with shutters and a balcony of flowers. Nobody is in its windows.",
	# kitchen
	"IMG_9718": "The kitchen, sink side. A tall cupboard with glass doors stands on the left. Drawers and a worktop with cooking tools, plates and the sink run along the wall. A hanging cupboard has a box on top. The fridge is at the right edge.",
	"kitchen": "The kitchen, sink side. A tall cupboard with glass doors stands on the left. Drawers and a worktop with cooking tools, plates and the sink run along the wall. A hanging cupboard has a box on top. The fridge is at the right edge.", # the demo has it under this name
	"kitchen_fridge": "The kitchen, table side: the fridge on the left, a bare table with a chair, a tall plant, and a window with a view of tall buildings.",
	"kitchen_fridge_afterbreakfast": "The kitchen, table side. A cup and a used plate are on the table. Behind it are the fridge, a plant, and a window with a view of tall buildings.",
	"breakfast_cutscene": "Breakfast from above: two fried eggs and a strip of bacon form a smiling face on the plate. There is a fork on the right and a cup above.",
	"kitchen_sink": "The sink up close. There are red stains in it, and a stack of dirty dishes and a glass. A cloth hangs over the edge. Clean plates and washing-up liquid stand behind it.",
	# strange corridor
	"Corridor_weird_First_Weird_Zone": "A dark purple corridor, almost empty. A calendar page for June is taped to the wall. A red arrow on it points left.",
	"corridor_weird_calendarsbooks": "A corridor with June calendars all over both walls, their dates circled and crossed out in red. Piles of books and papers cover the floor. A door is at the far end.",
	"Corridor_weird_zoomCalendar": "A June calendar up close. Days are circled, crossed out and filled in with red.",
	"Corridor_weird_bridge": "Huge piles of books block the way. Some covers say Human Body. Far behind them is a small door with a glowing sign.",
	"Corridor_weird_Exit": "You climb over the books, your hand reaching out in front of you. Ahead is a closed door with a glowing sign: Exit.",
	"gamescenes_weird_afterKitchen_4": "A long room like a library, with a bookshelf on the left and a desk covered in calendars on the right. Papers lie everywhere. At the back, the black outline of a person stands by the desk.",
	"gamescenes_weird_afterKitchen_5": "The black figure walks away with an armful of books and papers.",
	"gamescenes_weird_afterKitchen_6": "The figure trips and falls flat on the floor. The papers scatter.",
	"gamescenes_weird_afterKitchen_7": "The black figure lies face down on the floor, with loose pages in front of it.",
	"gamescenes_weird_afterKitchen_8": "A July calendar page lies on the floor. Three days are circled in red, and one of them has arrows pointing at it.",
	"gamescenes_weird_afterKitchen_9": "Your hand reaches for the calendar page.",
	"gamescenes_weird_afterKitchen_10": "Another hand, in a black glove, grabs the page at the same moment.",
	"gamescenes_weird_afterKitchen_11": "A young man with messy dark hair, tired eyes and smudged cheeks smiles at you. He wears a dark shirt and black gloves, and holds the July page.",
	"gamescenes_weird_afterKitchen_12": "He stands in the library with a bundle of calendar pages under his arm, grinning and spreading his other hand in welcome.",
	"gamescenes_weird_afterKitchen_13": "He puts a hand to his chin and looks up, thinking. A question mark hangs beside his head.",
	"gamescenes_weird_afterKitchen_14": "He smiles, tilts his head and holds up a book.",
	"gamescenes_weird_afterKitchen_15": "He holds up the July page and points at its circled days with a marker.",
	"gamescenes_weird_afterKitchen_16": "He leans closer, still pointing at the July page. His smile is gone.",
	"gamescenes_weird_afterKitchen_17": "He points a finger up and grins.",
	"gamescenes_weird_afterKitchen_18": "His face is close. He stares at you, no longer smiling.",
	"gamescenes_weird_afterKitchen_19": "He laughs behind his gloved hand.",
	"gamescenes_weird_afterKitchen_20": "The library room. The stranger sits at the desk with his back half turned, writing on the calendars. The door at the far end is open to you.",
	"gamescenes_weird_afterKitchen_21": "He turns to you with calendar pages under one arm and a marker in his hand. Little thought bubbles with dates circle his head.",
	"gamescenes_weird_afterKitchen_22": "He holds the marker to his mouth, thinking. The thought bubbles still circle his head.",
	"gamescenes_weird_afterKitchen_23": "He grins stiffly, the pages crumpled in his fist. The thought bubbles still circle his head.",
	# bathroom key
	"toiletkey_cutscene": "Your hand turns a key in the lock of the bathroom door.",
	# bathroom
	"bathroom_left": "The bathroom, bathtub side. A bathtub with a shower and a half open curtain, a towel on the wall, and a mat on the floor.",
	"bathroom_right": "The bathroom, washbasin side: a toilet, a cabinet with a plant and folded towels on top, and a washbasin under a mirror cabinet. There is a mat on the floor.",
	"bathroom_left_shower": "The bathtub from above, empty and clean. Two bottles stand on a rack by the shower tap.",
	"bathroom_mirror_closed": "The mirror above the washbasin. You see yourself: messy short hair, dark rings under your eyes, a white shirt and a knitted vest. The cabinet door beside the mirror is closed. Soap stands by the tap.",
	"bathroom_mirror_opened": "The mirror cabinet is open. Your tired face looks back from the mirror beside it.",
	"bathroom_mirror_afterweird": "The mirror. Dark scribbles like fingers rest on both shoulders of your reflection. The cabinet beside it is open and empty.",
	"oldbathroom_mirror_closed": "The mirror above the washbasin. The cabinet is closed.",
	"oldbathroom_mirror_opened": "The mirror above the washbasin. The cabinet is open.",
	"bathroom_mirror_cutscene_0": "The dark mat on the bathroom floor.",
	"bathroom_mirror_cutscene_1": "Cracks spread across the floor and the mat.",
	"bathroom_mirror_cutscene_2": "The floor has collapsed. There is a black hole where the mat was.",
	"bathroom_mirror_cutscene_3": "Black hands rise out of the hole.",
	"bathroom_mirror_cutscene_4": "Your face from the side. A black hand closes around your neck from behind.",
	"bathroom_mirror_cutscene_5": "In the mirror: black hands grip your neck from both sides. Your eyes are wide open.",
	"bathroom_left_weird": "The bathtub side has changed. Dark liquid runs down the walls, the towel is stained, dark shapes stick out over the edge of the tub, and half of the floor has fallen into a black pit.",
	"bathroom_right_weird": "The washbasin side has changed. Dark liquid runs down the walls and the washbasin. The front half of the floor has fallen into a black pit.",
	"bathroom_left_weird_shower": "A jointed mannequin without a face lies in the bathtub. Black streaks run down the wall behind it.",
	"bathroom_left_weird_shower_water": "The bathtub is full of swirling water. Only the mannequin's head and one knee stick out.",
	"Bathroom_Pit": "Looking down over the broken edge into the pit. Two glowing eyes stare up out of the black.",
	# the stranger in the bathroom
	"gamescenes_weird_bathroom_1": "The stranger is right in front of you. He grins, waves one hand and holds you back by the arm with the other.",
	"gamescenes_weird_bathroom_2": "Still holding your arm, he purses his lips and wags a finger.",
	"gamescenes_weird_bathroom_3": "He lets go and backs away, waving both hands, eyes wide.",
	"gamescenes_weird_bathroom_4": "He smiles from close by, his hand curled as if holding something.",
	"gamescenes_weird_bathroom_5": "He holds up a small pocket watch and smiles with his eyes closed.",
	"gamescenes_weird_bathroom_6": "He stands a few steps away with his arms crossed, talking cheerfully.",
	"gamescenes_weird_bathroom_7": "He leans in and points straight at you with a smirk.",
	"gamescenes_weird_bathroom_8": "Arms crossed, he smiles and lifts one finger.",
	"gamescenes_weird_bathroom_9": "Arms crossed, he looks to the side. His smile is gone.",
	"gamescenes_weird_bathroom_10": "He leans back against the washbasin and looks away, mouth slightly open. His shadow falls on the mirror.",
	"gamescenes_weird_bathroom_11": "Leaning on the washbasin, he waves with a wide smile, eyes closed.",
	"gamescenes_weird_bathroom_12": "He is walking off, drawn small and simple with a plain smiling face. Your hand reaches after him.",
	"gamescenes_weird_bathroom_13": "He stops and looks back over his shoulder, hand on his hip.",
	"gamescenes_weird_bathroom_14": "He looks back at you and smiles.",
	"gamescenes_weird_bathroom_15": "He turns his back and waves goodbye.",
	# attic
	"trapdoor_cutscene": "The hook of the pole slides into the slot of the trapdoor latch.",
	"ending_0": "You sit on the edge of your trapdoor and look down at your own legs. Around you is a vast dark space with a curved horizon. Many open trapdoors are scattered over it, and an arm reaches out of one on the left.",
	"ending_after_exit_0": "The dark space. A trapdoor lies ahead on the right, an arm sticks out of another on the left. In the distance stands a bright doorway.",
	"ending_1": "A person hangs out of an open trapdoor, face down on the ground. The arms, the hands and the ground are stained with blood.",
	"ending_2": "A person lies bent over the edge of a trapdoor, covered in blood. Further off lies another one.",
	"ending_3": "A closed trapdoor. Behind it, a person with bloody hands lies half out of another one.",
	"ending_4": "You from the side, looking ahead, tense.",
	"ending_after_exit_1": "Behind you: your own open trapdoor, alone on the dark ground.",
	"ending_after_exit_2": "A long black hand with claws reaches out of the trapdoor.",
	"ending_after_exit_3": "A second black arm comes out.",
	"ending_after_exit_4": "A creature pulls itself up: a black, dripping body with long arms, and an alarm clock for a head.",
	"ending_after_exit_5": "The creature towers over you. Its head is an alarm clock with a bell on top, ears with spirals, and black slime dripping down.",
	"ending_13": "Your legs, running.",
	# struggle, both endings
	"ending_bad_0": "You are on the ground, legs in front of you. The clock-headed creature leans over you and has grabbed your leg with a black claw.",
	"ending_bad_1": "Up close: the black claw squeezes your knee. The clock face is behind it.",
	"ending_bad_2": "Your empty hand, stretched out in the dark.",
	"ending_bad_3": "The creature comes down on you. You hold up both hands to stop it.",
	"ending_lastscreen_bad": "The clock face fades into the dark. Its hand reaches for you.",
	"ending_good_0": "You are on the ground, legs in front of you. The clock-headed creature leans over you and has grabbed your leg with a black claw.",
	"ending_good_1": "Your hand comes up out of the dark, holding the scissors like a knife.",
	"ending_good_2": "You stab the scissors into the black claw. Red splashes everywhere.",
	"ending_good_3": "The creature rears back screaming, with a jagged mouth across the clock face. Its claw sprays red.",
	"ending_lastscreen_good_0": "You run over the dark ground, past the trapdoors, towards a glowing white doorway.",
	"ending_lastscreen_good_1": "Your hand reaches into the bright doorway.",
	"ending_lastscreen_good_2": "Darkness.",
	"ending_lastscreen_good_3": "Natural colours, for the first time: your wet hand, held up in front of a pale blue bathroom ceiling. A yellow shower curtain hangs on the left.",
	"ending_lastscreen_good_4": "Past the yellow curtain, over the edge of the bathtub: your washbasin and mirror. The floor is whole.",
	"ending_lastscreen_good_5": "You lie in a bathtub full of clear water. Your knees stick out.",
	"ending_lastscreen_good_6": "You sit up in the bathtub in your clothes: orange hair, a green vest, soaking wet and puzzled.",
	"ending_lastscreen_good_7": "The main corridor in its real, warm colours. You stand in it, seen from behind at leg height, in a dark skirt and brown knee socks.",
	"ending_lastscreen_good_8": "You from behind, looking up at the ceiling.",
	"ending_lastscreen_good_9": "The ceiling. It is only a ceiling. There is no trapdoor.",
	"ending_lastscreen_good_10": "The front door, brown wood, with post in the letterbox, a red umbrella and coats.",
	"ending_lastscreen_good_11": "Your hand reaches for the golden doorknob.",
	"ending_lastscreen_good_12": "You stand in the open front door in bright light, look back and smile.",
	"secret_ending": "You sleep on your side with a small cat toy next to you. The shadow of someone with messy hair falls over you.",
	# explore mode, in natural colours
	"introduction_explore_0": "The front door opens. A hand in a blue coat sleeve pushes it.",
	"introduction_explore_1": "You come in smiling, in a long blue coat and with your orange hair ruffled, carrying shopping bags.",
	"introduction_explore_2": "You put the shopping bags down on either side of you.",
	"explore_maincorridor": "The main corridor in warm, natural colours: green walls, brown doors, a dark red carpet, a tall plant, and pictures. A calendar page lies on the carpet further on. There is no trapdoor in the ceiling.",
	"explore_hall": "The front door of brown wood, with a peephole and an empty letterbox. A dark coat hangs on the left, and a red umbrella stands on the right.",
	"explore_bedroombed": "Your bedroom in natural colours. The bed is made, with a pink blanket. There are green trees and blue sky outside, a colourful painting on the wall, and the photo on the nightstand.",
	"explore_bedroom_desk": "Your desk in natural colours: red books, a plant, an open anatomy book and a bottle of water. The brain chart and yellow notes hang on the wall, under a shelf of books with a box.",
	"explore_BedroomDesk_window": "A bright blue sky with white clouds. Children play by a swing between green trees.",
	"explore_bedroomdesk_wardrobe": "Inside the wardrobe: colourful clothes on hangers and a neat pile of folded clothes. The bottom on the left is empty.",
	"explore_corridortobathroom": "The bathroom door of brown wood, slightly open, with the sign: Toilet.",
	"explore_corridorToKitchen": "The corridor to the kitchen in natural colours: green walls, a plant, a chest of drawers with a yellow lamp, a window and a painting on the right. Two calendar pages with red marks lie on the carpet. The boxes are gone.",
	"explore_corridorToKitchen_window": "The house opposite in bright daylight, with a red roof, green shutters and plants on the balcony. Someone stands in one of its windows.",
	"explore_kitchen_sink_mainview": "The kitchen, sink side, in natural colours: the glass cupboard, wooden cupboards, plates and the sink. Three calendar pages with red marks lie on the floor.",
	"explore_kitchen_fridge": "The kitchen, table side. A calendar with one day circled in red hangs on the white fridge. Pens and a notebook are on the table. The window shows blue sky and tall buildings.",
	"explore_kitchen_sink": "The sink, clean and empty, with a yellow checked cloth over the edge. Clean plates, a red cloth and washing-up liquid stand around it.",
	"explore_bathroom_left": "The bathroom, bathtub side: pale blue tiles, a white bathtub with a yellow curtain, a pink towel and a blue mat.",
	"explore_bathroom_right": "The bathroom, washbasin side: a toilet, a brown cabinet with a plant and pink towels on it, and a white washbasin under the mirror. The floor is whole.",
	"explore_bathroom_shower_inside": "The bathtub from above, clean and white, with two bottles on the rack.",
	"explore_bathroom_mirror": "The mirror. You smile back at yourself: orange hair, a brown checked jumper, no more dark rings under your eyes.",
	"explore_easter_egg_0": "A secret room full of screens and cables, where the makers of the game are at work: someone with glasses and a red bow draws on a tablet, someone in a yellow hoodie sits at the computer, and someone with a bird's head for a hat holds a laptop.",
	"explore_easter_egg_1": "The one with the red bow looks up from the tablet at you, startled.",
}

# Things that appear in, or vanish from, a room.
const O = {
	"bedroomdesk_book_alt_closed": "The notebook is closed.",
	"bedroomdesk_book_alt_opened": "The notebook is open.",
	"bedroomdesk_book_correct_closed": "The anatomy book is closed.",
	"bedroomdesk_book_correct_opened": "The anatomy book is open.",
	"bedroomdesk_book_correct_opened_with_key": "The anatomy book is open. A small key lies between its pages.",
	"bedroomdesk_bathroomkey": "A small key lies in the book.",
	"bedroom_desk_wardrobe_tool": "A long pole with a hook at the end leans against the back wall.",
	"bathroom_mouthwash": "Mouthwash is on the top shelf.",
	"bathroom_toothpaste": "Toothpaste is on the middle shelf.",
	"bathroom_toothbrusher": "A toothbrush in a cup is on the bottom shelf.",
	"kitchen_scissors_dirty": "A pair of scissors, red with stains, lies in the middle of the sink.",
	"kitchen_scissors_cleaned": "A clean pair of scissors lies in the middle of the sink.",
	"ending_lastscreen_good_npc": "Behind the door, half hidden, the stranger peeks out and grins.",
}

const MENUS = {
	"MainMenu": "Behind the menu, seen from above: you lie in a bathtub, in water up to your chest, and look up with wide dark eyes. You have messy hair, a white shirt and a ruffled vest, and your arms rest on the edges of the tub. In front of you is the title in thin white letters: Looking Up I See Only A Ceiling.",
	"mainmenu_artwork_dlc0": "Behind the menu: you, with short pink hair, freckles and yellow eyes, in a dark blue coat over a brown checked dress. You smile in surprise and hold a hand up to your forehead. Behind you is a blue and green sky with white clouds. Above you is the title in thin white letters: Looking Up I See Only A Ceiling.",
}

func _key(path):
	return path.get_file().get_basename()

func _find(table, key):
	for book in [self, relapse, recall]:
		if book and book.get(table).has(key):
			return book.get(table)[key]
	return ""

func overlay(path):
	var k = _key(path)
	return _find("O", k)

func describe(path, overlays, _room):
	var parts = []
	if path != "":
		var k = _key(path)
		var text = _find("P", k)
		if text == "": # a person where the picture should be
			text = _find("O", k)
		parts.append(text if text != "" else "A picture without a description yet.")
	for o in overlays:
		if overlay(o) != "":
			parts.append(overlay(o))
	return " ".join(PoolStringArray(parts))

func short(path):
	# the first sentence, up to a colon
	return describe(path, [], "").split(":")[0].split(". ")[0].trim_suffix(".") + "."

func screen(name, art = ""):
	if MENUS.has(_key(art)):
		return MENUS[_key(art)] # the full game changes its menu picture later on
	return MENUS.get(name, "There is no picture to describe here.")

func missing(path):
	return path != "" and describe(path, [], "").begins_with("A picture without") and overlay(path) == ""
