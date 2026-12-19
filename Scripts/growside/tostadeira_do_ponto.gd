class_name TostadeiraDoPonto
extends RefCounted

## Fatia 2417: A tostadeira de grade do ponto, que marca o paozinho com listras douradas e faz a fila da manha andar mais devagar de tanto o cheiro prender.

const PRECO_tostadeira := 6100
const GORJETA_tostadeira := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_tostadeira)
	comprada = true

static func gorjeta_tostadeira() -> int:
	return GORJETA_tostadeira if comprada else 0
