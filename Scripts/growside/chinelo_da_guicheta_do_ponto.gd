class_name ChineloDaGuichetaDoPonto
extends RefCounted

## Fatia 3272: chinelo de folia pendurado que a guicheta usa no fim do turno

const PRECO_CHINELOGUICHETA := 8665
const GORJETA_CHINELOGUICHETA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CHINELOGUICHETA)
	comprada = true

static func gorjeta_chineloguicheta() -> int:
	return GORJETA_CHINELOGUICHETA if comprada else 0
