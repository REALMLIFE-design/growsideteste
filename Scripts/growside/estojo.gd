extends RefCounted
class_name EstojoDoCobrador

## Estojo do cobrador: R$180 na Loja do celular. O estojo de couro
## com trocado separado que o cobrador da linha 42 aposenta — o Levi
## catraca e troco com cara de quem nasceu nisso: o bico de cobrador
## paga R$60 em vez de R$40.

const PRECO_ESTOJO := 180
const PAGAMENTO_COBRADOR_ESTOJO := 60
const PAGAMENTO_COBRADOR_PADRAO := 40

static var comprado := false

static func comprar() -> bool:
	if comprado:
		return false
	if not Grana.gastar(PRECO_ESTOJO):
		return false
	comprado = true
	return true

static func pagamento_cobrador() -> int:
	if comprado:
		return PAGAMENTO_COBRADOR_ESTOJO
	return PAGAMENTO_COBRADOR_PADRAO
