extends RefCounted
class_name MoedeiroDoBalcao

## Fatia 372: o moedeiro de lata que a vó prende no balcão da
## esquina, comprado no celular por R$230: cada fiado quitado
## rende a bonificação do moedeiro, moeda por moeda na lata.

const PRECO_MOEDEIRO := 230
const BONIFICACAO_PAGAMENTO := 10

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_MOEDEIRO):
		return false
	comprada = true
	return true

static func bonificacao_pagamento() -> int:
	if comprada:
		return BONIFICACAO_PAGAMENTO
	return 0
