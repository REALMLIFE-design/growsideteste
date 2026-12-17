class_name GibaoDoFazendeiro
extends RefCounted

## Gibão do Fazendeiro: R$250 na Loja do celular. O gibão de
## couro do fazendeiro: quando a encomenda da roça chega
## inteira, o menino ganha +R$30 de caixinha da fazenda.

const PRECO_GIBAO := 250
const CAIXINHA_FAZENDA := 30

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_GIBAO):
		return false
	comprada = true
	return true

static func caixinha() -> int:
	if comprada:
		return CAIXINHA_FAZENDA
	return 0
