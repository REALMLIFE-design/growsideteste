class_name CestoDeLixaDoQuintal
extends RefCounted

## Fatia 3467: Cesto de lixa, o cesto de lixa no quintal lijava a madeira do celeiro e deixava o chaqu da casa limpo.

const PRECO_LIXALQUINTAL := 9130
const GORJETA_LIXALQUINTAL := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_LIXALQUINTAL)
	comprada = true

static func gorjeta_lixalquintal() -> int:
	return GORJETA_LIXALQUINTAL if comprada else 0
