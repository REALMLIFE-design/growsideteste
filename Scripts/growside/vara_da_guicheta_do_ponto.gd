class_name VaraDaGuichetaDoPonto
extends RefCounted

## Fatia 3217: vara de bambu que a guicheta usa pra alcançar a lona do toldo

const PRECO_VARAGUICHETA := 8500
const GORJETA_VARAGUICHETA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_VARAGUICHETA)
	comprada = true

static func gorjeta_varaguicheta() -> int:
	return GORJETA_VARAGUICHETA if comprada else 0
