class_name ViseiraDaGuichetaDoPonto
extends RefCounted

## Fatia 3327: A viseira curva da guicheta do ponto, que corta o sol das onze e deixa ver o bilhete na hora.

const PRECO_VISEIRAGUICHETA := 8830
const GORJETA_VISEIRAGUICHETA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_VISEIRAGUICHETA)
	comprada = true

static func gorjeta_viseiraguicheta() -> int:
	return GORJETA_VISEIRAGUICHETA if comprada else 0
