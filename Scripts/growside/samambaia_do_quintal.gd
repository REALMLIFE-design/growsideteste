class_name SamambaiaDoQuintal
extends RefCounted

## Fatia 1771: a samambaia do quintal enfeitava a parede verde do fundo e a visita que regava a samambaia do quintal tirava foto pra lembrar e cada visita rendia prata

const PRECO_samambaia := 4162
const GORJETA_samambaia := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_samambaia)
	comprada = true

static func gorjeta_samambaia() -> int:
	return GORJETA_samambaia if comprada else 0
