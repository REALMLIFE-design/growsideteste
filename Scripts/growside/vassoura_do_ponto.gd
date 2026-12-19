class_name VassouraDoPonto
extends RefCounted

## Fatia 1617: a vassoura do ponto varria a poeira da calçada antes da abertura e a visita que chegava cedo via a vassoura trabalhando e já entrava confiando e cada visita rendia prata

const PRECO_vassoura := 3700
const GORJETA_vassoura := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_vassoura)
	comprada = true

static func gorjeta_vassoura() -> int:
	return GORJETA_vassoura if comprada else 0
