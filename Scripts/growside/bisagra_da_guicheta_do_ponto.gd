class_name BisagraDaGuichetaDoPonto
extends RefCounted

## Fatia 3377: A bisagra gasta da guicheta do ponto, dobradica de ferro que já viu milhares de bilhetes saírem.

const PRECO_BISAGRAGUICHETA := 8980
const GORJETA_BISAGRAGUICHETA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BISAGRAGUICHETA)
	comprada = true

static func gorjeta_bisagraguicheta() -> int:
	return GORJETA_BISAGRAGUICHETA if comprada else 0
