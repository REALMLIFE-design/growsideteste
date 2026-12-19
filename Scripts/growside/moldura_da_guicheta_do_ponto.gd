class_name MolduraDaGuichetaDoPonto
extends RefCounted

## Fatia 3222: moldura pintada de azul que enfeita a guicheta do ponto

const PRECO_MOLDURAGUICHETA := 8515
const GORJETA_MOLDURAGUICHETA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_MOLDURAGUICHETA)
	comprada = true

static func gorjeta_molduraguicheta() -> int:
	return GORJETA_MOLDURAGUICHETA if comprada else 0
