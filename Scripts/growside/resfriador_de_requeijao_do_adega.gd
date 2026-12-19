class_name ResfriadorDeRequeijaoDoAdega
extends RefCounted

## Fatia 3991: Resfriador de Requeijao da Adega, O resfriador de requeijao da adega mantinha os produtos frescos..

const PRECO_REQUEIJAO := 9654
const GORJETA_REQUEIJAO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_REQUEIJAO)
	comprada = true

static func gorjeta_requeijao() -> int:
	return GORJETA_REQUEIJAO if comprada else 0
