class_name TocaDiscoDoPonto
extends RefCounted

## Fatia 2142: o toca-disco do ponto girava o vinil da banca no agulhinho de sempre e cada visita rendia prata

const PRECO_TOCADISCO := 5275
const GORJETA_TOCADISCO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TOCADISCO)
	comprada = true

static func gorjeta_tocadiusco() -> int:
	return GORJETA_TOCADISCO if comprada else 0
