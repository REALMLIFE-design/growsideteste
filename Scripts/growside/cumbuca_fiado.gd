extends RefCounted
class_name CumbucaDoFiado

## Fatia 345: a cumbuca de vidro que fica em cima do balcão da
## vendinha, comprada no celular por R$240: fregues da fiado deixa
## a moedinha da boa vontade na cumbuca a cada dívida quitada.

const PRECO_CUMBUCA := 240
const MOEDA_POR_PAGAMENTO := 9

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_CUMBUCA):
		return false
	comprada = true
	return true

static func moeda_boa_vontade() -> int:
	if comprada:
		return MOEDA_POR_PAGAMENTO
	return 0
