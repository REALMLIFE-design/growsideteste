class_name QuadradinhoDaGuichetaDoPonto
extends RefCounted

## Fatia 3242: quadradinho de lousa onde se risca o horario do ultimo onibus

const PRECO_QUADRADINHOGUICHETA := 8575
const GORJETA_QUADRADINHOGUICHETA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_QUADRADINHOGUICHETA)
	comprada = true

static func gorjeta_quadradinhoguicheta() -> int:
	return GORJETA_QUADRADINHOGUICHETA if comprada else 0
