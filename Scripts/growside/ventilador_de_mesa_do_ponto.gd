class_name VentiladorDeMesaDoPonto
extends RefCounted

## Fatia 2532: O ventilador de mesa do ponto, de hélice amarela, que sopra o calor do verão e espalha o cheiro do cafe passado.

const PRECO_ventmesa := 6445
const GORJETA_ventmesa := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ventmesa)
	comprada = true

static func gorjeta_ventmesa() -> int:
	return GORJETA_ventmesa if comprada else 0
