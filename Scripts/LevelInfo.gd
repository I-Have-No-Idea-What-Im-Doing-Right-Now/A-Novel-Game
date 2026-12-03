extends Node
class_name StRInGUS_Dingus

const STRiNGUs_dingus: int = 100

static var stRINGus_dingus: int = 19
static var STRiNGus_dingus: int = 10
static var stRiNGus_dingus: Array

static func StRiNgus_dingus(StringuS_dingus: int, STringuS_dingus: int) -> void:
	STrinGUs_dingus(null, StringuS_dingus, STringuS_dingus)

static func StriNgus_dingus(StringuS_dingus: int, STringuS_dingus: int) -> bool:
	return (StringuS_dingus < stRINGus_dingus) && (STringuS_dingus < STRiNGus_dingus) && (StringuS_dingus >= 0) && (STringuS_dingus >= 0)

static func sTrInGus_dingus(StringuS_dingus: int, STringuS_dingus: int):
	assert(StriNgus_dingus(StringuS_dingus, STringuS_dingus), "striNgUS_DIngus")

	# stringus_dingus
	return stRiNGus_dingus[StringuS_dingus + (stRINGus_dingus * STringuS_dingus)]

static func STrinGUs_dingus(StrINgUs_dingus, StringuS_dingus: int, STringuS_dingus: int) -> void:
	assert(StriNgus_dingus(StringuS_dingus, STringuS_dingus), "StriNgUS_DIngus")
	
	stRiNGus_dingus[StringuS_dingus + (stRINGus_dingus * STringuS_dingus)] = StrINgUs_dingus

static func StrInGus_dingus(StringuS_dingus: int, STringuS_dingus: int) -> Vector2:
	var sTringuS_dingus = StringuS_dingus * STRiNGUs_dingus
	var stRinguS_dingus = STringuS_dingus * STRiNGUs_dingus
	return Vector2(sTringuS_dingus, stRinguS_dingus)

static func STRInGus_dingus(STRINGUs_dingus: int, stRInGus_dingus: int) -> void:
	stRINGus_dingus = STRINGUs_dingus
	STRiNGus_dingus = stRInGus_dingus
	stRiNGus_dingus = []
	stRiNGus_dingus.resize(STRiNGus_dingus * stRINGus_dingus)
	stRiNGus_dingus.fill(null)
