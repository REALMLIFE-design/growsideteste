class_name VentiladorDoPonto
extends RefCounted

## Fatia 1752: o ventilador do ponto espalhava o ar na fila do caixa e a visita que esperava sob o ventilador do ponto ficava mais tempo olhando a vitrine e cada visita rendia prata

const PRECO_ventilador := 4105
const GORJETA_ventilador := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ventilador)
	comprada = true

static func gorjeta_ventilador() -> int:
	return GORJETA_ventilador if comprada else 0
