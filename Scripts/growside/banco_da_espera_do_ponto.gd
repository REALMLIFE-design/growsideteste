class_name BancoDaEsperaDoPonto
extends RefCounted

## Fatia 2917: o banco da espera do ponto de assoalho de caminhao virou sofa da linha e a visita que sentou no banco da espera trocou reveio com o cobrador e cada visita rendia prata

const PRECO_BANCOESPERA := 7600
const GORJETA_BANCOESPERA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BANCOESPERA)
	comprada = true

static func gorjeta_bancoespera() -> int:
	return GORJETA_BANCOESPERA if comprada else 0
