class_name GamelaDeTirarCascaDaAdega
extends RefCounted

## Fatia 2620: gamela de madeira onde se descasca mandioca na adega

const PRECO_GAMELACASCA := 6709
const GORJETA_GAMELACASCA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_GAMELACASCA)
	comprada = true

static func gorjeta_gamelacasca() -> int:
	return GORJETA_GAMELACASCA if comprada else 0
