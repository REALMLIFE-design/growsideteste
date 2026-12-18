class_name CaldeiraoDoDiaDoBar
extends RefCounted

## Fatia 2048: o caldeirao do dia do bar apitou na hora do almoço com o fundo escurecido de sempre e o fregues que repetiu o caldeirao do dia do bar e cada visita rendia prata

const PRECO_CALDEIRAODIA := 4993
const GORJETA_CALDEIRAODIA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CALDEIRAODIA)
	comprada = true

static func gorjeta_caldeiraodia() -> int:
	return GORJETA_CALDEIRAODIA if comprada else 0
