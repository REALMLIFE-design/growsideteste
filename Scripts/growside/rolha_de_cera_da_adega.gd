class_name RolhaDeCeraDaAdega
extends RefCounted

## Fatia 1580: a rolha de cera da adega selava a garrafa da reserva da casa e o fregues que quebrava o selo da cera provava o vinho da safra guardada e cada visita rendia prata

const PRECO_cera := 3589
const GORJETA_cera := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_cera)
	comprada = true

static func gorjeta_cera() -> int:
	return GORJETA_cera if comprada else 0
