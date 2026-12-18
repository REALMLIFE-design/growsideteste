class_name MilhoDoCaldoDoBar
extends RefCounted

## Fatia 3403: O milho debulhado no caldo, que engrossa o caldinho e adoça a briga de preço da mesa de sinuca.

const PRECO_MILHOCALDO := 9058
const GORJETA_MILHOCALDO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_MILHOCALDO)
	comprada = true

static func gorjeta_milhocaldo() -> int:
	return GORJETA_MILHOCALDO if comprada else 0
