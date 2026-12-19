class_name BandejaDaAdega
extends RefCounted

## Fatia 1610: a bandeja da adega servia a dose dupla do fregues freguês do balcão e o fregues que recebia a bandeja cumprimentava a casa e cada visita rendia prata

const PRECO_bandeja := 3679
const GORJETA_bandeja := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_bandeja)
	comprada = true

static func gorjeta_bandeja() -> int:
	return GORJETA_bandeja if comprada else 0
