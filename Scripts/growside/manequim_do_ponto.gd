class_name ManequimDoPonto
extends RefCounted

## Fatia 1812: o manequim do ponto vestia a roupa nova na janela da loja e a visita que parava no manequim do ponto entrava pra provar a peça e cada visita rendia prata

const PRECO_manequim := 4285
const GORJETA_manequim := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_manequim)
	comprada = true

static func gorjeta_manequim() -> int:
	return GORJETA_manequim if comprada else 0
