class_name TampaDoGarrafaoDoAdego
extends RefCounted

## Fatia 3155: a tampa do garrafao do adego de cortiça grossa selou o garrafão da casa depois da rodada de sábado e a visita que prensou a tampa do garrafao guardou a bebida pra festa de semana e cada visita rendia prata

const PRECO_TAMPAGARRAFAO := 8314
const GORJETA_TAMPAGARRAFAO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TAMPAGARRAFAO)
	comprada = true

static func gorjeta_tampagarrafao() -> int:
	return GORJETA_TAMPAGARRAFAO if comprada else 0
