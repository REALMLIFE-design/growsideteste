class_name CantilDoQuintal
extends RefCounted

## Fatia 2696: o cantil do quintal de lata riscada, companheiro de pescaria do seu Lino que nunca faltou agua limpa

const PRECO_CANTIL := 6937
const GORJETA_CANTIL := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CANTIL)
	comprada = true

static func gorjeta_cantil() -> int:
	return GORJETA_CANTIL if comprada else 0
