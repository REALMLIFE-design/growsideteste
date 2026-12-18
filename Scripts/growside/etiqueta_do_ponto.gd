class_name EtiquetaDoPonto
extends RefCounted

## Fatia 1637: a etiqueta do ponto marcava o preço do lápis na prateleira e a visita que lia a etiqueta conferia o troco na hora da compra e cada visita rendia prata

const PRECO_etiqueta := 3760
const GORJETA_etiqueta := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_etiqueta)
	comprada = true

static func gorjeta_etiqueta() -> int:
	return GORJETA_etiqueta if comprada else 0
