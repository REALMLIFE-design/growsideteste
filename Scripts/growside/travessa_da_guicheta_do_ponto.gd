class_name TravessaDaGuichetaDoPonto
extends RefCounted

## Fatia 3257: travessa onde a guicheta guarda o lanche do meio do turno

const PRECO_TRAVESSAGUICHETA := 8620
const GORJETA_TRAVESSAGUICHETA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TRAVESSAGUICHETA)
	comprada = true

static func gorjeta_travessaguicheta() -> int:
	return GORJETA_TRAVESSAGUICHETA if comprada else 0
