class_name AlambiqueNovoDaAdega
extends RefCounted

## Fatia 1720: o alambique novo da adega destilava a cachaça da safra no fundo do quintal da casa e o fregues que provava do alambique novo da adega pedia a garrafa inteira e cada visita rendia prata

const PRECO_alambiquenovo := 4009
const GORJETA_alambiquenovo := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_alambiquenovo)
	comprada = true

static func gorjeta_alambiquenovo() -> int:
	return GORJETA_alambiquenovo if comprada else 0
