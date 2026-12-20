extends RefCounted
class_name AssoalhoDaGaragem

## Fatia 418: o assoalho de borracha que o Levi estica na garagem pra
## não raspar o carro na vaga, comprado no celular por R$270: vaga
## forrada rende o desconto do borracheiro a cada compra de carro.

const PRECO_ASSOALHO := 270
const DESCONTO_BORRACHEIRO := 12

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_ASSOALHO):
		return false
	comprada = true
	return true

static func desconto_borracheiro() -> int:
	if comprada:
		return DESCONTO_BORRACHEIRO
	return 0
