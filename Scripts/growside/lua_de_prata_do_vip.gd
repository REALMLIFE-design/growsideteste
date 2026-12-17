class_name LuaDePrataDoVip
extends RefCounted

const PRECO_LUA_DE_PRATA := 1993
const GORJETA_LUA_DE_PRATA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_LUA_DE_PRATA)
	comprada = true

static func gorjeta_lua_de_prata() -> int:
	return GORJETA_LUA_DE_PRATA if comprada else 0
