class_name TrilhoDaGuichetaDoPonto
extends RefCounted

## Fatia 3312: O trilho da guicheta por onde corre a portinhola, engraxado com oleo de maquina de costura.

const PRECO_TRILHOGUICHETA := 8785
const GORJETA_TRILHOGUICHETA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TRILHOGUICHETA)
	comprada = true

static func gorjeta_trilhoguicheta() -> int:
	return GORJETA_TRILHOGUICHETA if comprada else 0
