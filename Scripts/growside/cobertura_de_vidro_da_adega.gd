class_name CoberturaDeVidroDaAdega
extends RefCounted

## Fatia 1365: a cobertura de vidro do balcão da adega mostrava o tira-gosto do dia sem poeira e o fregues que apontava o dedo no vidro já tinha decidido o almoço e cada visita rendia prata

const PRECO_VIDRO := 2944
const GORJETA_VIDRO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_VIDRO)
	comprada = true

static func gorjeta_vidro() -> int:
	return GORJETA_VIDRO if comprada else 0
