class_name PeneiraDeQuinoaDoQuintalLote4128
extends RefCounted

## Fatia 4128: Peneira de Quinoa do Quintal, O peneira de quinoa do quintal foi adicionado ao jogo..

const PRECO_PENEIRA_DE_QUINOA_DO_QUINTAL := 9791
const GORJETA_PENEIRA_DE_QUINOA_DO_QUINTAL := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PENEIRA_DE_QUINOA_DO_QUINTAL)
	comprada = true

static func gorjeta_peneira_de_quinoa_do_quintal() -> int:
	return GORJETA_PENEIRA_DE_QUINOA_DO_QUINTAL if comprada else 0
