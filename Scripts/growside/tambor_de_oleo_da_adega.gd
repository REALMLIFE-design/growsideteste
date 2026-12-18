class_name TamborDeOleoDaAdega
extends RefCounted

## Fatia 2515: O tambor de oleo da adega, cortado ao meio, que guarda colher de pau e historia de panela de barro.

const PRECO_tamboleo := 6394
const GORJETA_tamboleo := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_tamboleo)
	comprada = true

static func gorjeta_tamboleo() -> int:
	return GORJETA_tamboleo if comprada else 0
