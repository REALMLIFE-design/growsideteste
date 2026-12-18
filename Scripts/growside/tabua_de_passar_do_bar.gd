class_name TabuaDePassarDoBar
extends RefCounted

## Fatia 2373: Tabua de passar guardada no fundo do bar e cada visita rendia prata

const PRECO_tabpassar := 5968
const GORJETA_tabpassar := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_tabpassar)
	comprada = true

static func gorjeta_tabpassar() -> int:
	return GORJETA_tabpassar if comprada else 0
