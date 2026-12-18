class_name CaixinhaDePimentaDaAdega
extends RefCounted

## Fatia 1405: a caixinha de pimenta de mel no balcão da adega era o desafio do fregues novo e quem provava sem beber água ganhava a rodada por conta da casa e cada visita rendia prata

const PRECO_CAIXINHA := 3064
const GORJETA_CAIXINHA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CAIXINHA)
	comprada = true

static func gorjeta_caixinha() -> int:
	return GORJETA_CAIXINHA if comprada else 0
