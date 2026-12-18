class_name RolhaDeVidroDaAdega
extends RefCounted

## Fatia 2015: a rolha de vidro da adega fechou o vinho da guarda com o estalo de vidro lapidado e o fregues que guardou a rolha de vidro da adega colecionou a data da colheita e cada visita rendia prata

const PRECO_ROLHAVIDRO := 4894
const GORJETA_ROLHAVIDRO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ROLHAVIDRO)
	comprada = true

static func gorjeta_rolhavidro() -> int:
	return GORJETA_ROLHAVIDRO if comprada else 0
