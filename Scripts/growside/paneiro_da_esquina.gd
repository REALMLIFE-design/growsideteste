class_name PaneiroDaEsquina
extends RefCounted

## Fatia 2934: o paneiro da esquina de palha tecida pendurava do gancho da banca cheio de maxixe e a visita que escolheu no paneiro da esquina levou o tempero verde da semana e cada visita rendia prata

const PRECO_PANEIRO := 7651
const GORJETA_PANEIRO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PANEIRO)
	comprada = true

static func gorjeta_paneiro() -> int:
	return GORJETA_PANEIRO if comprada else 0
