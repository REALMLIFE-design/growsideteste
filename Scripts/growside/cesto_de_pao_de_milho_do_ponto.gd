class_name CestoDePaoDeMilhoDoPonto
extends RefCounted

## Fatia 3517: Cesto de pao de milho, o cesto de pao de milho no ponto guardava o pao de fuba e vendia na praca.

const PRECO_MILHO := 9180
const GORJETA_MILHO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_MILHO)
	comprada = true

static func gorjeta_milho() -> int:
	return GORJETA_MILHO if comprada else 0
