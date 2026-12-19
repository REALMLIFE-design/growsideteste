class_name RasteloDePlantioDoQuintal
extends RefCounted

## Fatia 3802: Rastelo de Plantio do Quintal, O rastelo de plantio do quintal nivelava a terra para as novas mudas..

const PRECO_PLANTIO := 9465
const GORJETA_PLANTIO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PLANTIO)
	comprada = true

static func gorjeta_plantio() -> int:
	return GORJETA_PLANTIO if comprada else 0
