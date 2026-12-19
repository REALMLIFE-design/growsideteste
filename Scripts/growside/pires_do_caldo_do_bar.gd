class_name PiresDoCaldoDoBar
extends RefCounted

## Fatia 3193: pires rachado que segura a colher do caldo sem cair na mesa

const PRECO_PIRESCALDO := 8428
const GORJETA_PIRESCALDO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PIRESCALDO)
	comprada = true

static func gorjeta_pirescaldo() -> int:
	return GORJETA_PIRESCALDO if comprada else 0
