class_name PenelaDeCozinharDoQuintal
extends RefCounted

## Fatia 3642: Penela de Cozinhar do Quintal, A penela de cozinhar do quintal preparava o ensopado da roda de sabado..

const PRECO_COZINHA := 9305
const GORJETA_COZINHA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COZINHA)
	comprada = true

static func gorjeta_cozinha() -> int:
	return GORJETA_COZINHA if comprada else 0
