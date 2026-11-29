extends Node
class_name PlayerSave

const SAVEPATH = "user://save.dat"

static var data := {
	"levels_unlocked": [1]
}

static func save() -> void:
	print("Saving")
	var saveFile := FileAccess.open(SAVEPATH, FileAccess.WRITE)
	if saveFile:
		saveFile.store_var(data)
		saveFile.close()
		print("Saved data:")
		print(data)

static func load() -> void:
	print("Loading save")
	var saveFile := FileAccess.open(SAVEPATH, FileAccess.READ)
	if saveFile:
		print("Found Save")
		var loadedData = saveFile.get_var()
		saveFile.close()
		if typeof(loadedData) == TYPE_DICTIONARY:
			data.merge(loadedData, true)
			print("Loaded data:")
			print(data)
