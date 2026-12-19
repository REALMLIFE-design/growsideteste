class_name LampiaoDaBancadaDoPonto
extends RefCounted

## Fatia 2777: o lampiao da bancada do ponto acesa quando escurecia cedo e a visita que esperava o onibus da noite lia o horario na luz do lampiao e cada visita rendia prata

const PRECO_LAMPIAO := 7180
const GORJETA_LAMPIAO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_LAMPIAO)
	comprada = true

static func gorjeta_lampiao() -> int:
	return GORJETA_LAMPIAO if comprada else 0
