class_name DamajuanaDaAdega
extends RefCounted

const PRECO_DAMAJUANA := 1705
const GORJETA_DAMAJUANA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_DAMAJUANA)
	comprada = true

static func gorjeta_damajuana() -> int:
	return GORJETA_DAMAJUANA if comprada else 0
