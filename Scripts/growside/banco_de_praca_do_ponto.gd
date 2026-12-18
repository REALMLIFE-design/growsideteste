class_name BancoDePracaDoPonto
extends RefCounted

## Fatia 1247: o banco de praca em frente ao ponto dava vista pro campo de trigo e a visita sentava pra esperar a vez conversando e cada visita rendia prata

const PRECO_BANCO := 2602
const GORJETA_BANCO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BANCO)
	comprada = true

static func gorjeta_banco() -> int:
	return GORJETA_BANCO if comprada else 0
