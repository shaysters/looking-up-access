extends Reference
# The mod's own settings: an in-game list, saved without the player seeing a file.

const FILE = "user://looking_up_access.cfg"
const ITEMS = [
	["pictures", "Picture descriptions", ["in full the first time, then short", "always in full", "only with the l key"]],
	["time", "Time limits", ["normal", "double time", "no time limit"]],
	["position", "Position in lists", ["on", "off"]],
	["kinds", "What a spot does, such as inspect or go", ["on", "off"]],
	["speakers", "Who is speaking", ["on", "off"]],
]
var values = {}

func _init():
	var c = ConfigFile.new()
	c.load(FILE)
	for i in ITEMS:
		var v = c.get_value("settings", i[0], 0)
		values[i[0]] = v if typeof(v) == TYPE_INT and v >= 0 and v < i[2].size() else 0

func value(id):
	return values[id]

func text(index):
	var i = ITEMS[index]
	return i[1] + ": " + i[2][values[i[0]]]

func change(index, step):
	var i = ITEMS[index]
	values[i[0]] = posmod(values[i[0]] + step, i[2].size())
	var c = ConfigFile.new()
	for id in values:
		c.set_value("settings", id, values[id])
	return c.save(FILE) == OK
