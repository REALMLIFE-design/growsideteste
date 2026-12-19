class_name CestoDePaoDeMilhoDoQuintal
extends RefCounted

## Fatia 3477: Cesto de pao de milho, o cesto de pao de milho no quintal guardava o pao de fuba e cheirava festa de domingo.

const PRECO_MILHO := 9140
const GORJETA_MILHO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_MILHO)
	comprada = true

static func gorjeta_milho() -> int:
	return GORJETA_MILHO if comprada else 0
