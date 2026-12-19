class_name PanosDeCozinhaDoBar
extends RefCounted

## Fatia 3733: Panos de Cozinha do Bar, Os panos de cozinha do bar secavam os utensilios apos o preparo..

const PRECO_COZINHA := 9396
const GORJETA_COZINHA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COZINHA)
	comprada = true

static func gorjeta_cozinha() -> int:
	return GORJETA_COZINHA if comprada else 0
