class_name CasquinhaDeCajuDoBar
extends RefCounted

## Fatia 2913: a casquinha de caju do bar de barro pequeno servia o torresmo de porcao e a visita que devolveu a casquinha de caju lavou na hora pra dona e cada visita rendia prata

const PRECO_CASQUINHACAJU := 7588
const GORJETA_CASQUINHACAJU := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CASQUINHACAJU)
	comprada = true

static func gorjeta_casquinhacaju() -> int:
	return GORJETA_CASQUINHACAJU if comprada else 0
