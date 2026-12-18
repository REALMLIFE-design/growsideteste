class_name TachoDeDoceDaAdega
extends RefCounted

## Fatia 1500: o tacho de doce no fogão da adega mexia o brigadeiro de colher de pau e a visita que provava o doce do tacho pedia a receita antes de ir e cada visita rendia prata

const PRECO_tachodoce := 3349
const GORJETA_tachodoce := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_tachodoce)
	comprada = true

static func gorjeta_tachodoce() -> int:
	return GORJETA_tachodoce if comprada else 0
