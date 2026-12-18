class_name CintoDaTrocaDoPonto
extends RefCounted

## Fatia 3022: o cinto da troca do ponto de couro gasto guardava a latinha do troco da linha e a visita que contou o troco do cinto da troca saiu com a moeda da sorte do dia e cada visita rendia prata

const PRECO_CINTOTROCA := 7915
const GORJETA_CINTOTROCA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CINTOTROCA)
	comprada = true

static func gorjeta_cintotroca() -> int:
	return GORJETA_CINTOTROCA if comprada else 0
