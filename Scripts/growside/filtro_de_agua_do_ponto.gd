class_name FiltroDeÁguaDoPonto
extends RefCounted

## Fatia 1467: o filtro de barro na quina do balcão do ponto deixava a água gelada da vila e a visita que bebia a água do filtro pedia outra dose de bolo junto e cada visita rendia prata

const PRECO_filtroagua := 3250
const GORJETA_filtroagua := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_filtroagua)
	comprada = true

static func gorjeta_filtroagua() -> int:
	return GORJETA_filtroagua if comprada else 0
