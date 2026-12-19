class_name PeitorilDaGuichetaDoPonto
extends RefCounted

## Fatia 3372: O peitoril da guicheta, borda de madeira onde o fregues apoia o cotovelo enquanto decide.

const PRECO_PEITORILGUICHETA := 8965
const GORJETA_PEITORILGUICHETA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PEITORILGUICHETA)
	comprada = true

static func gorjeta_peitorilguicheta() -> int:
	return GORJETA_PEITORILGUICHETA if comprada else 0
