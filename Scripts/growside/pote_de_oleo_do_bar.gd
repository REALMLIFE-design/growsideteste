class_name PoteDeOleoDoBar
extends RefCounted

## Fatia 3490: Pote de oleo, o pote de oleo no bar guardava o oleo da fritura e nao deixava faltar na roda.

const PRECO_POTE := 9153
const GORJETA_POTE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_POTE)
	comprada = true

static func gorjeta_pote() -> int:
	return GORJETA_POTE if comprada else 0
