class_name MouraoDoQuintal
extends RefCounted

## Fatia 2641: o mourao de aroeira do quintal, segurava o varal, a rede e a corda de secar o quiabo da dona Lurdes

const PRECO_MOURAO := 6772
const GORJETA_MOURAO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_MOURAO)
	comprada = true

static func gorjeta_mourao() -> int:
	return GORJETA_MOURAO if comprada else 0
