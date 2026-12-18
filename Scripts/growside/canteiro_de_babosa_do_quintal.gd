class_name CanteiroDeBabosaDoQuintal
extends RefCounted

## Fatia 1506: o canteiro de babosa no quintal era o farmácia da casa e a visita que queimava o braço no sol levava o gel da babosa de graça e cada visita rendia prata

const PRECO_canteirobabosa := 3367
const GORJETA_canteirobabosa := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_canteirobabosa)
	comprada = true

static func gorjeta_canteirobabosa() -> int:
	return GORJETA_canteirobabosa if comprada else 0
