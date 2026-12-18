class_name ChinelaoDoBar
extends RefCounted

## Fatia 1858: o chinela do bar ficava no canto pra quem quisesse tirar o sapato no fim da noite e o fregues que calçava o chinela do bar virava meia hora contando caso e cada visita rendia prata

const PRECO_chinelao := 4423
const GORJETA_chinelao := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_chinelao)
	comprada = true

static func gorjeta_chinelao() -> int:
	return GORJETA_chinelao if comprada else 0
