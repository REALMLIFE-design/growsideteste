class_name PrumoDaAdega
extends RefCounted

## Fatia 2690: o prumo da adega pendurado no parafuso da viga, peso de chumbo que o avo usava para nivelar os tarugos

const PRECO_PRUMO := 6919
const GORJETA_PRUMO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PRUMO)
	comprada = true

static func gorjeta_prumo() -> int:
	return GORJETA_PRUMO if comprada else 0
