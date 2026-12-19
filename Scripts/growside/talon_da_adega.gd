class_name TalonDaAdega
extends RefCounted

## Fatia 1690: o talão da adega anotava a conta fiado do mês no bloquinho do balcão e o fregues que assava o talão da adega guardava o confete da dívida e cada visita rendia prata

const PRECO_talon := 3919
const GORJETA_talon := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_talon)
	comprada = true

static func gorjeta_talon() -> int:
	return GORJETA_talon if comprada else 0
