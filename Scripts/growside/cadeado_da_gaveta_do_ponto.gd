class_name CadeadoDaGavetaDoPonto
extends RefCounted

## Fatia 2207: o cadeado da gaveta do ponto trancou o caixa no fim do dia e cada visita rendia prata

const PRECO_CADEADO := 5470
const GORJETA_CADEADO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CADEADO)
	comprada = true

static func gorjeta_cadeado() -> int:
	return GORJETA_CADEADO if comprada else 0
