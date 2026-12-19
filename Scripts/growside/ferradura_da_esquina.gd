class_name FerraduraDaEsquina
extends RefCounted

## Fatia 1279: a ferradura enferrujada pendurada no poste da esquina era amuleto de sorte da quadra e a visita tocava nela antes de seguir viagem e cada visita rendia prata

const PRECO_FERRADURA := 2686
const GORJETA_FERRADURA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FERRADURA)
	comprada = true

static func gorjeta_ferradura() -> int:
	return GORJETA_FERRADURA if comprada else 0
