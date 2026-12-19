class_name BombonaDoAdega
extends RefCounted

## Fatia 3641: Bombona da Adega, A bombona da adega guardava o vinho especial para a ocasiao da dona..

const PRECO_VINHO := 9304
const GORJETA_VINHO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_VINHO)
	comprada = true

static func gorjeta_vinho() -> int:
	return GORJETA_VINHO if comprada else 0
