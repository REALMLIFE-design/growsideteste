class_name PortaDosFundosDoBar
extends RefCounted

## Fatia 2508: A porta dos fundos do bar, que range mas nunca trancou, e por onde entra o cliente que tem pressa de contar segredo.

const PRECO_portfundos := 6373
const GORJETA_portfundos := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_portfundos)
	comprada = true

static func gorjeta_portfundos() -> int:
	return GORJETA_portfundos if comprada else 0
