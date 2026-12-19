class_name TravaDaGavetaDoPonto
extends RefCounted

## Fatia 3182: trava de corrente que segura a gaveta do troco em dia de festa

const PRECO_TRAVAGAVETA := 8395
const GORJETA_TRAVAGAVETA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TRAVAGAVETA)
	comprada = true

static func gorjeta_travagaveta() -> int:
	return GORJETA_TRAVAGAVETA if comprada else 0
