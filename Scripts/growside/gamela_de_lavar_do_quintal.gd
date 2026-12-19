class_name GamelaDeLavarDoQuintal
extends RefCounted

## Fatia 3627: Gamela de Lavar do Quintal, A gamela de lavar do quintal guardava a agua da lavagem da roupa da visita..

const PRECO_LAVA := 9290
const GORJETA_LAVA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_LAVA)
	comprada = true

static func gorjeta_lava() -> int:
	return GORJETA_LAVA if comprada else 0
