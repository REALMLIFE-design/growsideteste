class_name AntenaDaGuichetaDoPonto
extends RefCounted

## Fatia 3197: antena torta que ajuda a guicheta a ouvir o onibus chegando

const PRECO_ANTENAGUICHETA := 8440
const GORJETA_ANTENAGUICHETA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ANTENAGUICHETA)
	comprada = true

static func gorjeta_antenaguicheta() -> int:
	return GORJETA_ANTENAGUICHETA if comprada else 0
