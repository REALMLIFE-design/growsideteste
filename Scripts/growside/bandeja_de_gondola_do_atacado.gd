extends RefCounted
class_name BandejaDeGondolaDoAtacado

## Fatia 552: a bandeja de gondola que abastece a
## prateleira do atacado sem tirar o cliente da fila,
## comprada por R$514: cada reposicao rende +R$11
## da gorjeta da gondola sempre cheia.

const PRECO_BANDEJA_GONDOLA := 514
const GORJETA_BANDEJA_GONDOLA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_BANDEJA_GONDOLA):
		return false
	comprada = true
	return true

static func gorjeta_bandeja_gondola() -> int:
	if comprada:
		return GORJETA_BANDEJA_GONDOLA
	return 0
