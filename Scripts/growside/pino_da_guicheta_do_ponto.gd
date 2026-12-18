class_name PinoDaGuichetaDoPonto
extends RefCounted

## Fatia 3357: O pino de aco da guicheta do ponto, travando a gaveta do troco com um clique seco.

const PRECO_PINOGUICHETA := 8920
const GORJETA_PINOGUICHETA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PINOGUICHETA)
	comprada = true

static func gorjeta_pinoguicheta() -> int:
	return GORJETA_PINOGUICHETA if comprada else 0
