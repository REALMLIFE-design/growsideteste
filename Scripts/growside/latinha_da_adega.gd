class_name LatinhaDaAdega
extends RefCounted

## Fatia 2380: Latinha de cerveja guardada na adega e cada visita rendia prata

const PRECO_latinha := 5989
const GORJETA_latinha := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_latinha)
	comprada = true

static func gorjeta_latinha() -> int:
	return GORJETA_latinha if comprada else 0
