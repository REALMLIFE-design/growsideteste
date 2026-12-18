class_name SuporteDaGuichetaDoPonto
extends RefCounted

## Fatia 3247: suporte de madeira que ergue a guicheta na altura do peito

const PRECO_SUPORTEGUICHETA := 8590
const GORJETA_SUPORTEGUICHETA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_SUPORTEGUICHETA)
	comprada = true

static func gorjeta_suporteguicheta() -> int:
	return GORJETA_SUPORTEGUICHETA if comprada else 0
