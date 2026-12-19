class_name CorreiaDaGuichetaDoPonto
extends RefCounted

## Fatia 3392: A correia de couro que amarra a guicheta, ja surrada mas firme igual promessa de feirante.

const PRECO_CORREIAGUICHETA := 9025
const GORJETA_CORREIAGUICHETA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CORREIAGUICHETA)
	comprada = true

static func gorjeta_correiaguicheta() -> int:
	return GORJETA_CORREIAGUICHETA if comprada else 0
