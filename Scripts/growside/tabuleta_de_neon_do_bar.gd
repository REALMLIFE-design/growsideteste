class_name TabuletaDeNeonDoBar
extends RefCounted

## Fatia 1428: a tabuleta de neon vermelho na parede do bar piscava o nome da casa e a visita que vinha de longe guiava pelo brilho e chegava na rodada e cada visita rendia prata

const PRECO_tabuletaneon := 3133
const GORJETA_tabuletaneon := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_tabuletaneon)
	comprada = true

static func gorjeta_tabuletaneon() -> int:
	return GORJETA_tabuletaneon if comprada else 0
