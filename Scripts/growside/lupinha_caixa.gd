extends RefCounted
class_name LupinhaDoCaixa

## Fatia 425: a lupinha de vidro que o Déde deixa em cima do caixa,
## comprada no celular por R$215: olhando o troco na lupinha, cada
## semente comprada rende +R$7 de gorjeta do troco conferido.

const PRECO_LUPINHA := 215
const GORJETA_LUPINHA := 7

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_LUPINHA):
		return false
	comprada = true
	return true

static func gorjeta_lupinha() -> int:
	if comprada:
		return GORJETA_LUPINHA
	return 0
