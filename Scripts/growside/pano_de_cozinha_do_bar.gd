class_name PanoDeCozinhaDoBar
extends RefCounted

## Fatia 3663: Pano de Cozinha do Bar, O pano de cozinha do bar secava os utensilios entre um pedido e outro..

const PRECO_COZINHA := 9326
const GORJETA_COZINHA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COZINHA)
	comprada = true

static func gorjeta_cozinha() -> int:
	return GORJETA_COZINHA if comprada else 0
