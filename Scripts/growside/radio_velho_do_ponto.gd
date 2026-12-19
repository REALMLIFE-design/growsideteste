class_name RadioVelhoDoPonto
extends RefCounted

## Fatia 3576: Radio Velho do Ponto, O radio velho do ponto de venda tocava o samba de roda mais pedido da visita..

const PRECO_RADIO := 9239
const GORJETA_RADIO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_RADIO)
	comprada = true

static func gorjeta_radio() -> int:
	return GORJETA_RADIO if comprada else 0
