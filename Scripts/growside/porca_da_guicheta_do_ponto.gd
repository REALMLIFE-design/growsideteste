class_name PorcaDaGuichetaDoPonto
extends RefCounted

## Fatia 3337: A porca que aperta o parafuso da guicheta do ponto, casal de ferro que nunca deixa a aba cair.

const PRECO_PORCAGUICHETA := 8860
const GORJETA_PORCAGUICHETA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PORCAGUICHETA)
	comprada = true

static func gorjeta_porcaguicheta() -> int:
	return GORJETA_PORCAGUICHETA if comprada else 0
