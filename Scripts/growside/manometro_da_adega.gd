class_name ManometroDaAdega
extends RefCounted

## Fatia 2630: o manometro amassado da adega que o Seu Juca consultava antes de regular a pressao do barril

const PRECO_MANOMETRO := 6739
const GORJETA_MANOMETRO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_MANOMETRO)
	comprada = true

static func gorjeta_manometro() -> int:
	return GORJETA_MANOMETRO if comprada else 0
