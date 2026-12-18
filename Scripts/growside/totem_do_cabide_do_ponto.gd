class_name TotemDoCabideDoPonto
extends RefCounted

## Fatia 2047: o totem do cabide do ponto anunciou o prato do dia com as letras pintadas de sempre e a visita que leu o totem do cabide do ponto na porta e cada visita rendia prata

const PRECO_TOTEMCABIDE := 4990
const GORJETA_TOTEMCABIDE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TOTEMCABIDE)
	comprada = true

static func gorjeta_totemcabide() -> int:
	return GORJETA_TOTEMCABIDE if comprada else 0
