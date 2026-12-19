class_name BandejaDeBalcãoDoPonto
extends RefCounted

## Fatia 1527: a bandeja de balcão do ponto circulava o troco da tarde e a visita que pagava na bandeja elogiava a atenção do caixa e cada visita rendia prata

const PRECO_bandejabalcao := 3430
const GORJETA_bandejabalcao := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_bandejabalcao)
	comprada = true

static func gorjeta_bandejabalcao() -> int:
	return GORJETA_bandejabalcao if comprada else 0
