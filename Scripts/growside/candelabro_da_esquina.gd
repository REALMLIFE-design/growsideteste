class_name CandelabroDaEsquina
extends RefCounted

## Fatia 2624: candelabro de velas que ilumina o santo da esquina

const PRECO_CANDELABRO := 6721
const GORJETA_CANDELABRO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CANDELABRO)
	comprada = true

static func gorjeta_candelabro() -> int:
	return GORJETA_CANDELABRO if comprada else 0
