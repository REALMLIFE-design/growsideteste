class_name PortaDoseDoBar
extends RefCounted

## Fatia 2923: o porta dose do bar de suporte de lata media a dose justa do cachaça da casa e a visita que serviu pelo porta dose nunca ficou devendo dose e cada visita rendia prata

const PRECO_PORTADOSE := 7618
const GORJETA_PORTADOSE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PORTADOSE)
	comprada = true

static func gorjeta_portadose() -> int:
	return GORJETA_PORTADOSE if comprada else 0
