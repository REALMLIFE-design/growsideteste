class_name FiltroDeAguaDoQuintal
extends RefCounted

## Fatia 3652: Filtro de Agua do Quintal, O filtro de agua do quintal deixava a agua limpa para o cha da dona..

const PRECO_FILTRO := 9315
const GORJETA_FILTRO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FILTRO)
	comprada = true

static func gorjeta_filtro() -> int:
	return GORJETA_FILTRO if comprada else 0
