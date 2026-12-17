class_name MesaDeJantarDaSede
extends RefCounted

const PRECO_MESA_DE_JANTAR := 2050
const GORJETA_MESA_DE_JANTAR := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_MESA_DE_JANTAR)
	comprada = true

static func gorjeta_mesa_de_jantar() -> int:
	return GORJETA_MESA_DE_JANTAR if comprada else 0
