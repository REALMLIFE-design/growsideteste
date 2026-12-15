extends RefCounted
class_name CafeteiraDaSala

## Fatia 338: a cafeteira elétrica que o Nino deixou na sala da Dona
## Sol, comprada no celular por R$270: visita com cheiro de café
## passado rende a generosidade da xícara e o troco da cafeteira
## volta junto com o pagamento da entrega.

const PRECO_CAFETEIRA := 270
const XICARA_POR_ENTREGA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_CAFETEIRA):
		return false
	comprada = true
	return true

static func generosidade() -> int:
	if comprada:
		return XICARA_POR_ENTREGA
	return 0
