class_name PortaGuardachuvaDoBar
extends RefCounted

## Fatia 2738: o porta-guardachuva do bar segurava os guarda-chuvas da chuva da tarde e a visita que deixava o guardachuva na porta voltava no outro dia com o chapéu de couro do avô e cada visita rendia prata

const PRECO_PORTAGUARDACHUVA := 7063
const GORJETA_PORTAGUARDACHUVA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PORTAGUARDACHUVA)
	comprada = true

static func gorjeta_portaguardachuva() -> int:
	return GORJETA_PORTAGUARDACHUVA if comprada else 0
