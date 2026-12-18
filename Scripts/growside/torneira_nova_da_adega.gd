class_name TorneiraNovaDaAdega
extends RefCounted

## Fatia 1740: a torneira nova da adega vertia o vinho da casa sem vazar gota e o fregues que provava da torneira nova da adega elogiava a dose limpa e cada visita rendia prata

const PRECO_torneiranova := 4069
const GORJETA_torneiranova := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_torneiranova)
	comprada = true

static func gorjeta_torneiranova() -> int:
	return GORJETA_torneiranova if comprada else 0
