extends RefCounted
class_name GavetaDoFiado

## Fatia 221: a gaveta de dinheiro que o Levi arma do lado da
## caderneta, comprada na Loja por R$240: pagou o fiado dentro do
## prazo, o Corredor solta o troco da confiança — quem paga em dia
## recebe +R$20 de volta junto do recibo.

const PRECO_GAVETA := 240
const BONUS_PAGAMENTO := 20

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_GAVETA):
		return false
	comprada = true
	return true

static func bonus_pagamento() -> int:
	if comprada:
		return BONUS_PAGAMENTO
	return 0
