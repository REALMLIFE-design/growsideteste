extends RefCounted
class_name CaixaDeFosforo

## Fatia 329: a caixinha de fosforo da padaria que o Nino balança no
## bolso do baile, comprada no celular por R$210: cada venda de oleo
## no baile rende o palito aceso que o mano agradece com trocado.

const PRECO_CAIXINHA := 210
const PALITO_POR_VENDA := 8

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_CAIXINHA):
		return false
	comprada = true
	return true

static func palito_aceso() -> int:
	if comprada:
		return PALITO_POR_VENDA
	return 0
