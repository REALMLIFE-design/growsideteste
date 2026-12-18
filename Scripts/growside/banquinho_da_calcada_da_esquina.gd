class_name BanquinhoDaCalçadaDaEsquina
extends RefCounted

## Fatia 1469: o banquinho de couro na calçada da esquina era o assento do mascate e a visita que sentava no banquinho comprava o cabelo do alicate e a notícia do dia e cada visita rendia prata

const PRECO_banquinho := 3256
const GORJETA_banquinho := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_banquinho)
	comprada = true

static func gorjeta_banquinho() -> int:
	return GORJETA_banquinho if comprada else 0
