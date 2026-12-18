class_name CovaDoTomateRoxoDoQuintal
extends RefCounted

## Fatia 3266: tomate roxo do quintal que só o dono sabe regar na hora certa

const PRECO_COVATOMATEROXO := 8647
const GORJETA_COVATOMATEROXO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COVATOMATEROXO)
	comprada = true

static func gorjeta_covatomateroxo() -> int:
	return GORJETA_COVATOMATEROXO if comprada else 0
