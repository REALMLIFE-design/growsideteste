class_name PacotinhoDeBalaDoPonto
extends RefCounted

## Fatia 2122: o pacotinho de bala do ponto adoçou a espera da fila com o papel torcido de sempre e a visita que beliscou o pacotinho de bala do ponto e cada visita rendia prata

const PRECO_PACBALA := 5215
const GORJETA_PACBALA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PACBALA)
	comprada = true

static func gorjeta_pacbala() -> int:
	return GORJETA_PACBALA if comprada else 0
