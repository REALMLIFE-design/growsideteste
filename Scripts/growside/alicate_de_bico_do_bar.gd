class_name AlicateDeBicoDoBar
extends RefCounted

## Fatia 3807: Alicate de Bico do Bar, O alicate de bico do bar apertava os pequenos parafusos dos equipamentos..

const PRECO_FERRAMENTA := 9470
const GORJETA_FERRAMENTA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FERRAMENTA)
	comprada = true

static func gorjeta_ferramenta() -> int:
	return GORJETA_FERRAMENTA if comprada else 0
