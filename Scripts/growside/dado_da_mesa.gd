extends RefCounted
class_name DadoDaMesa

## Fatia 334: o dado de osso que gira no balcao do Bar do Pixote,
## comprado no celular por R$250: cada venda de oleo no bar deixa
## a aposta do dado girando e o troco rola pro bolso.

const PRECO_DADO := 250
const APOSTA_POR_VENDA := 7

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_DADO):
		return false
	comprada = true
	return true

static func aposta_girando() -> int:
	if comprada:
		return APOSTA_POR_VENDA
	return 0
