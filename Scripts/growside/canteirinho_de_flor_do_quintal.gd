class_name CanteirinhoDeFlorDoQuintal
extends RefCounted

## Fatia 2786: o canteirinho de flor do quintal florescia a brinco de noiva na borda e a visita que colhia a flor do canteirinho levava o vasinho da muda nova e cada visita rendia prata

const PRECO_CANTEIRINHOFLOR := 7207
const GORJETA_CANTEIRINHOFLOR := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CANTEIRINHOFLOR)
	comprada = true

static func gorjeta_canteirinhoflor() -> int:
	return GORJETA_CANTEIRINHOFLOR if comprada else 0
