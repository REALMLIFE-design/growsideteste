class_name ColherDePauDaAdega
extends RefCounted

## Fatia 2610: colher de pau de louro mexendo o caldinho na adega

const PRECO_COLHERPAU := 6679
const GORJETA_COLHERPAU := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COLHERPAU)
	comprada = true

static func gorjeta_colherpau() -> int:
	return GORJETA_COLHERPAU if comprada else 0
