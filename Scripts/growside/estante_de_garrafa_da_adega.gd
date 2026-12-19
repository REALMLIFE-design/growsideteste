class_name EstanteDeGarrafaDaAdega
extends RefCounted

## Fatia 1590: a estante de garrafa da adega enfileirava o vinho da casa deitado na prateleira e o fregues que escolhia da estante levava a garrafa da safra boa e cada visita rendia prata

const PRECO_estantegarrafa := 3619
const GORJETA_estantegarrafa := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_estantegarrafa)
	comprada = true

static func gorjeta_estantegarrafa() -> int:
	return GORJETA_estantegarrafa if comprada else 0
