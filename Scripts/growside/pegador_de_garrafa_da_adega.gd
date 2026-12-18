class_name PegadorDeGarrafaDaAdega
extends RefCounted

## Fatia 1595: o pegador de garrafa da adega alcançava a garrafa do alto da prateleira e o fregues que via o pegador andando confiava na escolha do dono e cada visita rendia prata

const PRECO_pegador := 3634
const GORJETA_pegador := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_pegador)
	comprada = true

static func gorjeta_pegador() -> int:
	return GORJETA_pegador if comprada else 0
