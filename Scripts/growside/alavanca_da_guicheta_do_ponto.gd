class_name AlavancaDaGuichetaDoPonto
extends RefCounted

## Fatia 3292: A alavanca fria da guicheta que o Levi lubrifica pra bilhete sair liso e sem rasgo.

const PRECO_ALAVANCAGUICHETA := 8725
const GORJETA_ALAVANCAGUICHETA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ALAVANCAGUICHETA)
	comprada = true

static func gorjeta_gorjeta_alavancaguicheta() -> int:
	return GORJETA_ALAVANCAGUICHETA if comprada else 0
