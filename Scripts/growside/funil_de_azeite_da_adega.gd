class_name FunilDeAzeiteDaAdega
extends RefCounted

## Fatia 1930: o funil de azeite da adega enchia o frasco do fregues da feira da semana e a visita que trazia o funil de azeite da adega garantia o filete sem derramar na prata e cada visita rendia prata

const PRECO_funilazeite := 4639
const GORJETA_funilazeite := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_funilazeite)
	comprada = true

static func gorjeta_funilazeite() -> int:
	return GORJETA_funilazeite if comprada else 0
