extends RefCounted
class_name VehicleSpawnTable

# Tabela de spawn de veiculos por regiao.
# Cada regiao: lista de modelos comuns, raros e servicos.

const REGIOES := {
	"Quebrada": {
		"comuns": ["sedan_antigo", "hatch_popular", "pickup_velha"],
		"raros": ["lowrider", "tunado"],
		"servicos": ["taxi", "policia"],
		"densidade": 0.6,
	},
	"Suburbio": {
		"comuns": ["sedan_familiar", "suv", "minivan"],
		"raros": ["esportivo", "classico"],
		"servicos": ["taxi", "ambulancia"],
		"densidade": 0.5,
	},
	"Orla": {
		"comuns": ["conversivel", "suv", "hatch"],
		"raros": ["esportivo_luxo", "moto"],
		"servicos": ["policia", "ambulancia"],
		"densidade": 0.7,
	},
	"Downtown": {
		"comuns": ["sedan_executivo", "suv_luxo", "taxi"],
		"raros": ["superesportivo", "eletrico"],
		"servicos": ["policia", "bombeiros"],
		"densidade": 0.8,
	},
	"Porto": {
		"comuns": ["caminhao", "van_carga", "pickup"],
		"raros": ["caminhao_pesado"],
		"servicos": ["policia", "alfandega"],
		"densidade": 0.4,
	},
	"Montanhas": {
		"comuns": ["pickup_4x4", "suv_offroad", "moto_trilha"],
		"raros": ["quadriciclo", "buggy"],
		"servicos": [],
		"densidade": 0.3,
	},
	"RustDistrict": {
		"comuns": ["sedan_quebrado", "pickup_ferrugem"],
		"raros": ["muscle_antigo", "hot_rod"],
		"servicos": ["policia"],
		"densidade": 0.3,
	},
}

static func regioes() -> Array:
	return REGIOES.keys()

static func dados(regiao: String) -> Dictionary:
	return REGIOES.get(regiao, {})

static func sortear_modelo(regiao: String, raro: bool = false) -> String:
	var d := dados(regiao)
	if d.is_empty():
		return ""
	var lista: Array = d["raros"] if raro else d["comuns"]
	if lista.is_empty():
		return ""
	return lista[randi() % lista.size()]

static func servicos(regiao: String) -> Array:
	var d := dados(regiao)
	if d.is_empty():
		return []
	return d.get("servicos", [])

static func densidade(regiao: String) -> float:
	var d := dados(regiao)
	if d.is_empty():
		return 0.0
	return float(d.get("densidade", 0.0))
