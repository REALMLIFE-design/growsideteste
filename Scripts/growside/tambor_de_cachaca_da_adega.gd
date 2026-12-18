class_name TamborDeCachaçaDaAdega
extends RefCounted

## Fatia 1450: o tambor de cachaça no canto da adega guardava a branquinha da feira e a visita que provava a cachaça do tambor pedia o quentão da casa junto e cada visita rendia prata

const PRECO_tamborcacha := 3199
const GORJETA_tamborcacha := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_tamborcacha)
	comprada = true

static func gorjeta_tamborcacha() -> int:
	return GORJETA_tamborcacha if comprada else 0
