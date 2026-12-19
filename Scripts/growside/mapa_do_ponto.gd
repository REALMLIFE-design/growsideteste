class_name MapaDoPonto
extends RefCounted

## Fatia 1787: o mapa do ponto pendurava atrás do balcão com os borrões dos endereços e a visita que conferia o mapa do ponto saía com o endereço certo na mão e cada visita rendia prata

const PRECO_mapa := 4210
const GORJETA_mapa := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_mapa)
	comprada = true

static func gorjeta_mapa() -> int:
	return GORJETA_mapa if comprada else 0
