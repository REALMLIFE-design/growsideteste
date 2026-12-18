class_name RelogioDaEsquina
extends RefCounted

## Fatia 2269: relogio da esquina que marcava a hora do trago e cada visita rendia prata

const PRECO_RELOGIOESQ := 5656
const GORJETA_RELOGIOESQ := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_RELOGIOESQ)
	comprada = true

static func gorjeta_relogioesq() -> int:
	return GORJETA_RELOGIOESQ if comprada else 0
