class_name QuengaDaAdega
extends RefCounted

## Fatia 2590: colher de pau de cabo queimado pendurada na adega

const PRECO_QUENGA := 6619
const GORJETA_QUENGA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_QUENGA)
	comprada = true

static func gorjeta_quenga() -> int:
	return GORJETA_QUENGA if comprada else 0
