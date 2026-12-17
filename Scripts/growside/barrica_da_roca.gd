extends RefCounted
class_name BarricaDaRoca

## Fatia 479: a barrica de madeira que firmeza a carga no caminhão,
## comprada por R$315: cada encomenda da roça entregue
## com a carga firme rende +R$11 do frete garantido.

const PRECO_BARRICA := 315
const GORJETA_BARRICA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_BARRICA):
		return false
	comprada = true
	return true

static func frete_garantido() -> int:
	if comprada:
		return GORJETA_BARRICA
	return 0
