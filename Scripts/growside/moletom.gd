extends RefCounted
class_name MoletomFechado

## Fatia 167: o moletom fechado, comprado na Loja por R$190: o
## moletom cinza que o irmão mais velho deixou na gaveta — capuz
## embaixo do boné, aba reta por cima, o rosto vira névoa: com o
## boné na cabeça, a patrulha corre 20% mais devagar em vez de 10%.

const PRECO_MOLETOM := 190
const REDUCAO_EXTRA := 0.10

static var comprado := false

static func comprar() -> bool:
	if comprado:
		return false
	if not Grana.gastar(PRECO_MOLETOM):
		return false
	comprado = true
	return true

static func reducao_extra() -> float:
	if comprado:
		return REDUCAO_EXTRA
	return 0.0
