extends RefCounted
class_name BandejinhaDoCaixa

## Fatia 442: a bandejinha de plástico onde o troco descansa no balcão,
## comprada no celular por R$219: troco entregue arrumadinho rende
## +R$8 de gorjeta da moeda certinha.

const PRECO_BANDEJINHA := 219
const GORJETA_BANDEJINHA := 8

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_BANDEJINHA):
		return false
	comprada = true
	return true

static func gorjeta_bandejinha() -> int:
	if comprada:
		return GORJETA_BANDEJINHA
	return 0
