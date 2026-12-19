class_name CerquinhaDoQuintal
extends RefCounted

## Fatia 1646: a cerquinha do quintal cercava o canteiro da horta do fundo e a visita que olhava por cima da cerquinha pedia a mudinha da horta e cada visita rendia prata

const PRECO_cerquinha := 3787
const GORJETA_cerquinha := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_cerquinha)
	comprada = true

static func gorjeta_cerquinha() -> int:
	return GORJETA_cerquinha if comprada else 0
