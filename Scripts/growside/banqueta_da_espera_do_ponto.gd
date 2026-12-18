class_name BanquetaDaEsperaDoPonto
extends RefCounted

## Fatia 3107: a banqueta da espera do ponto de pés tortos descansou a perna da fila da tarde e a visita que sentou na banqueta da espera esperou a corrida sem cansar e cada visita rendia prata

const PRECO_BANQUETAESPERA := 8170
const GORJETA_BANQUETAESPERA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BANQUETAESPERA)
	comprada = true

static func gorjeta_banquetaespera() -> int:
	return GORJETA_BANQUETAESPERA if comprada else 0
