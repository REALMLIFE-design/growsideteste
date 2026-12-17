extends RefCounted
class_name ChaveiroDoSindicato

## Fatia 126: o chaveiro do sindicato do prédio, comprado na Loja por R$160,
## faz o bico de zelador pagar R$110 em vez de R$80.

const PRECO_CHAVEIRO := 160
const PAGAMENTO_ZELADOR_CHAVEIRO := 110
const PAGAMENTO_ZELADOR_PADRAO := 80

static var comprado := false

static func comprar() -> bool:
	if comprado:
		return false
	if not Grana.gastar(PRECO_CHAVEIRO):
		return false
	comprado = true
	return true

static func pagamento_zelador() -> int:
	if comprado:
		return PAGAMENTO_ZELADOR_CHAVEIRO
	return PAGAMENTO_ZELADOR_PADRAO
