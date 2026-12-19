class_name ResfriadorDeCervejasDoAdega
extends RefCounted

## Fatia 3901: Resfriador de Cervejas da Adega, O resfriador de cervejas da adega mantinha as garrafas geladas..

const PRECO_CERVEJAS := 9564
const GORJETA_CERVEJAS := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CERVEJAS)
	comprada = true

static func gorjeta_cervejas() -> int:
	return GORJETA_CERVEJAS if comprada else 0
