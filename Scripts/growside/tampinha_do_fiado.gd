extends RefCounted
class_name TampinhaDoFiado

## Fatia 330: a tampinha de refrigerante que o Nino usa de cofre
## na hora de quitar o fiado, comprada no celular por R$220: cada
## pagamento de divida deixa a tampinha no balcao do Corredor com
## troquinho em cima.

const PRECO_TAMPINHA := 220
const TROQUINHO_POR_PAGAMENTO := 8

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_TAMPINHA):
		return false
	comprada = true
	return true

static func troquinho() -> int:
	if comprada:
		return TROQUINHO_POR_PAGAMENTO
	return 0
