class_name CachimboDoQuintal
extends RefCounted

## Fatia 1671: o cachimbo do quintal descansava na mesinha da varanda depois do jantar e a visita que trazia o cachimbo do quintal ficava na prosa até tarde e cada visita rendia prata

const PRECO_cachimbo := 3862
const GORJETA_cachimbo := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_cachimbo)
	comprada = true

static func gorjeta_cachimbo() -> int:
	return GORJETA_cachimbo if comprada else 0
