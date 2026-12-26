class_name PeneiraDeJutaDoQuintalLote4168
extends RefCounted

## Fatia 4168: Peneira de Juta do Quintal, O peneira de juta do quintal foi adicionado ao jogo..

const PRECO_PENEIRA_DE_JUTA_DO_QUINTAL := 9831
const GORJETA_PENEIRA_DE_JUTA_DO_QUINTAL := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PENEIRA_DE_JUTA_DO_QUINTAL)
	comprada = true

static func gorjeta_peneira_de_juta_do_quintal() -> int:
	return GORJETA_PENEIRA_DE_JUTA_DO_QUINTAL if comprada else 0
