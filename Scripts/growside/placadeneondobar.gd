class_name PlacaDeNeonDoBar
extends RefCounted

## Fatia 1234: a placa de neon amarela na janela do bar acendia quando escurecia e o fregues de longe ja sabia onde era o ponto e cada visita rendia prata

const PRECO_NEON := 2563
const GORJETA_NEON := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_NEON)
	comprada = true

static func gorjeta_neon() -> int:
	return GORJETA_NEON if comprada else 0
