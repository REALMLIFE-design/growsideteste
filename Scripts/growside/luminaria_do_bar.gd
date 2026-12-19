class_name LuminariaDoBar
extends RefCounted

## Fatia 1773: a luminária do bar baixava a luz na mesa do canto e o fregues que escolhia a luminária do bar ficava a noite toda conversando e cada visita rendia prata

const PRECO_luminaria := 4168
const GORJETA_luminaria := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_luminaria)
	comprada = true

static func gorjeta_luminaria() -> int:
	return GORJETA_luminaria if comprada else 0
