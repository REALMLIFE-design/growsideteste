class_name FunilDaAdega
extends RefCounted

## Fatia 1605: o funil da adega enchia a garrafa do vinho da casa sem derramar uma gota e o fregues que pedia o funil garantia a dose redonda e cada visita rendia prata

const PRECO_funil := 3664
const GORJETA_funil := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_funil)
	comprada = true

static func gorjeta_funil() -> int:
	return GORJETA_funil if comprada else 0
