class_name ForquilhaDeFibrasDoQuintal
extends RefCounted

## Fatia 3983: Forquilha de Fibras do Quintal, A forquilha de fibras do quintal revolvia a terra das plantas..

const PRECO_FORQUILHA_FIBRAS := 9646
const GORJETA_FORQUILHA_FIBRAS := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FORQUILHA_FIBRAS)
	comprada = true

static func gorjeta_forquilha_fibras() -> int:
	return GORJETA_FORQUILHA_FIBRAS if comprada else 0
