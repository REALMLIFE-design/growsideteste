class_name VidroDeLicorDaAdega
extends RefCounted

## Fatia 1895: o vidro de licor da adega guardava o doce da fruta da estação no fundo do balcão e o fregues que brindava o vidro de licor da adega falava mais alto da vida e cada visita rendia prata

const PRECO_licor := 4534
const GORJETA_licor := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_licor)
	comprada = true

static func gorjeta_licor() -> int:
	return GORJETA_licor if comprada else 0
