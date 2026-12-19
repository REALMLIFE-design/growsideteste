class_name EsperaDaAdega
extends RefCounted

## Fatia 2370: Banco de espera na porta da adega e cada visita rendia prata

const PRECO_espera := 5959
const GORJETA_espera := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_espera)
	comprada = true

static func gorjeta_espera() -> int:
	return GORJETA_espera if comprada else 0
