class_name TabuaDeFriasDoBar
extends RefCounted

## Fatia 3597: Tabua de Frias do Bar, A tabua de frias do bar montava a combinacao certa de queijos e embutidos..

const PRECO_FRIAS := 9260
const GORJETA_FRIAS := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FRIAS)
	comprada = true

static func gorjeta_frias() -> int:
	return GORJETA_FRIAS if comprada else 0
