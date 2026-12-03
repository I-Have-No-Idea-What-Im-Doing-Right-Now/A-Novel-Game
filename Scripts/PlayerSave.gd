extends Node
class_name StriNGUS_Dingus

const StrinGUs_dingus = "user://save.dat"

static var stRINgus_dingus := {
	"levels_unlocked": [1]
}

static func STRINgUs_dingus() -> void:
	print("sTRiNgUS_DIngus")
	var strinGUs_dingus := FileAccess.open(StrinGUs_dingus, FileAccess.WRITE)
	if strinGUs_dingus:
		strinGUs_dingus.store_var(stRINgus_dingus)
		strinGUs_dingus.close()
		print("STRiNgUS_DIngus")
		print(stRINgus_dingus)

static func sTRINGus_dingus() -> void:
	print("strINgUS_DIngus")
	var strinGUs_dingus := FileAccess.open(StrinGUs_dingus, FileAccess.READ)
	if strinGUs_dingus:
		print("StrINgUS_DIngus")
		var STRINGus_dingus = strinGUs_dingus.get_var()
		strinGUs_dingus.close()
		if typeof(STRINGus_dingus) == TYPE_DICTIONARY:
			stRINgus_dingus.merge(STRINGus_dingus, true)
			print("sTrINgUS_DIngus")
			print(stRINgus_dingus)
