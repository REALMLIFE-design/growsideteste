class_name PanoDoPonto
extends RefCounted

## Fatia 1677: o pano do ponto limpava o vidro da vitrine na virada do dia e a visita que via o pano do ponto passar sabia que a loja abria impecável e cada visita rendia prata

const PRECO_pano := 3880
const GORJETA_pano := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_pano)
	comprada = true

static func gorjeta_pano() -> int:
	return GORJETA_pano if comprada else 0
