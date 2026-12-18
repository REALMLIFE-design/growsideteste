class_name CapimDoQuintal
extends RefCounted

## Fatia 1641: o capim do quintal cobria o chão da beira do muro de verde e a visita que pisava o capim sentia o cheiro do campo no meio da rua e cada visita rendia prata

const PRECO_capim := 3772
const GORJETA_capim := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_capim)
	comprada = true

static func gorjeta_capim() -> int:
	return GORJETA_capim if comprada else 0
