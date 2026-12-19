class_name PortaCopoDoBar
extends RefCounted

## Fatia 1618: o porta-copo do bar enfileirava o copo limpo de cabeça pra baixo no balcão e o fregues que pegava o copo do porta-copo sabia que a rodada era servida na hora e cada visita rendia prata

const PRECO_portacopo := 3703
const GORJETA_portacopo := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_portacopo)
	comprada = true

static func gorjeta_portacopo() -> int:
	return GORJETA_portacopo if comprada else 0
