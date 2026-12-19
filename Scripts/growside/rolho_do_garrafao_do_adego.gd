class_name RolhoDoGarrafaoDoAdego
extends RefCounted

## Fatia 3310: O rolho de cortica do garrafa-o do adego, gasto redondo, que guarda o aroma da gelada de ontem.

const PRECO_ROLHOGARRAFAO := 8779
const GORJETA_ROLHOGARRAFAO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ROLHOGARRAFAO)
	comprada = true

static func gorjeta_rolhogarrafao() -> int:
	return GORJETA_ROLHOGARRAFAO if comprada else 0
