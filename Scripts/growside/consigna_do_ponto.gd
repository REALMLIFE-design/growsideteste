class_name ConsignaDoPonto
extends RefCounted

## Fatia 3676: Consigna do Ponto, A consigna do ponto de venda guardava as malas do passageiro ate a volta..

const PRECO_BAGAGEM := 9339
const GORJETA_BAGAGEM := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BAGAGEM)
	comprada = true

static func gorjeta_bagagem() -> int:
	return GORJETA_BAGAGEM if comprada else 0
