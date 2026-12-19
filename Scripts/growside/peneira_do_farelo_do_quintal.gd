class_name PeneiraDoFareloDoQuintal
extends RefCounted

## Fatia 3411: Peneira do farelo, a peneira de farelo no quintal peneirava a farinha do pão de cada manhã.

const PRECO_PENEIRAFARELO := 9074
const GORJETA_PENEIRAFARELO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PENEIRAFARELO)
	comprada = true

static func gorjeta_peneirafarelo() -> int:
	return GORJETA_PENEIRAFARELO if comprada else 0
