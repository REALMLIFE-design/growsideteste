class_name CaniveteDoBolsoDoBar
extends RefCounted

## Fatia 2808: o canivete do bolso do bar abria a latinha do doce de goiaba da dona do bar e a visita que pedia o canivete emprestado devolvida com o fio limpo do queijo e cada visita rendia prata

const PRECO_CANIVETE := 7273
const GORJETA_CANIVETE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CANIVETE)
	comprada = true

static func gorjeta_canivete() -> int:
	return GORJETA_CANIVETE if comprada else 0
