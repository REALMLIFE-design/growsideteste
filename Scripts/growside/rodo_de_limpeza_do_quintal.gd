class_name RodoDeLimpezaDoQuintal
extends RefCounted

## Fatia 3672: Rodo de Limpeza do Quintal, O rodo de limpeza do quintal retirava a agua do terreiro apos a lavagem..

const PRECO_LIMPEZA := 9335
const GORJETA_LIMPEZA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_LIMPEZA)
	comprada = true

static func gorjeta_limpeza() -> int:
	return GORJETA_LIMPEZA if comprada else 0
