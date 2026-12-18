class_name FitaDeEmbrulhoDoPonto
extends RefCounted

## Fatia 2107: a fita de embrulho do ponto amarrou o presente da festa com o lacinho torto de sempre e a visita que levou o embrulho da fita de embrulho do ponto e cada visita rendia prata

const PRECO_FITAEMBRULHO := 5170
const GORJETA_FITAEMBRULHO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FITAEMBRULHO)
	comprada = true

static func gorjeta_fitaembrulho() -> int:
	return GORJETA_FITAEMBRULHO if comprada else 0
