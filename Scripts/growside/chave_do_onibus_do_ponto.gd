class_name ChaveDoOnibusDoPonto
extends RefCounted

## Fatia 3122: a chave do onibus do ponto de cordinha colorida pendurada no vidro avisava quem era o motorista da linha e a visita que viu a chave do onibus subiu no carro certo da corrida e cada visita rendia prata

const PRECO_CHAVEONIBUS := 8215
const GORJETA_CHAVEONIBUS := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CHAVEONIBUS)
	comprada = true

static func gorjeta_chaveonibus() -> int:
	return GORJETA_CHAVEONIBUS if comprada else 0
