class_name GalinhaDangolaDoQuintal
extends RefCounted

## Fatia 2461: A galinha d'angola do quintal, que cuida do terreiro gritando pra tudo que e bicho e ninguem sabe se e alarme ou conversa.

const PRECO_galdangola := 6232
const GORJETA_galdangola := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_galdangola)
	comprada = true

static func gorjeta_galdangola() -> int:
	return GORJETA_galdangola if comprada else 0
