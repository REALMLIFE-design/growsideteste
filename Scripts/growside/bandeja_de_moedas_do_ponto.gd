class_name BandejaDeMoedasDoPonto
extends RefCounted

## Fatia 1957: a bandeja de moedas do ponto guardava o troco do dia com o tilintar do fim da tarde e o fregues que recebia o troco na bandeja de moedas do ponto contava a prata duas vezes com confianca e cada visita rendia prata

const PRECO_BANDEJAMOEDAS := 4720
const GORJETA_BANDEJAMOEDAS := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BANDEJAMOEDAS)
	comprada = true

static func gorjeta_bandejamoedas() -> int:
	return GORJETA_BANDEJAMOEDAS if comprada else 0
