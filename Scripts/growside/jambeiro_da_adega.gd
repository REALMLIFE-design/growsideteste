class_name JambeiroDaAdega
extends RefCounted

## Fatia 1440: o jambeiro na porta da adega dava a fruta vermelha doce e a visita que colhia o jambo comia na hora e levava um saquinho pra estrada e cada visita rendia prata

const PRECO_jambeiro := 3169
const GORJETA_jambeiro := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_jambeiro)
	comprada = true

static func gorjeta_jambeiro() -> int:
	return GORJETA_jambeiro if comprada else 0
