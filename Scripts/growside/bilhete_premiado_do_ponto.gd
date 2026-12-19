class_name BilhetePremiadoDoPonto
extends RefCounted

## Fatia 2667: o bilhete premiado do ponto colado no vidro, antigo premio da loteria esquiva que o dono emoldurou

const PRECO_BILHETE := 6850
const GORJETA_BILHETE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BILHETE)
	comprada = true

static func gorjeta_bilhete() -> int:
	return GORJETA_BILHETE if comprada else 0
