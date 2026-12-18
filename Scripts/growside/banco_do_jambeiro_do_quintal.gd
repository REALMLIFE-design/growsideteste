class_name BancoDoJambeiroDoQuintal
extends RefCounted

## Fatia 2806: o banco do jambeiro do quintal era o tronco cortado da arvore velha e a visita que sentava no banco do jambeiro contava o estrelar da noite no quintal e cada visita rendia prata

const PRECO_BANCOJAMBEIRO := 7267
const GORJETA_BANCOJAMBEIRO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BANCOJAMBEIRO)
	comprada = true

static func gorjeta_bancojambeiro() -> int:
	return GORJETA_BANCOJAMBEIRO if comprada else 0
