extends RefCounted
class_name ColeteDoVaranda

## Colete do varanda: R$550 na Loja do celular. O colete grossinho que
## o Varanda encosta no peito do Nino antes do baile — quando a Da Mare
## parte pra cima do ponto, o assalto dura 25% menos: colete segurou.

const PRECO_COLETE := 550
const REDUCAO_ASSALTO := 0.75

static var comprado := false

static func comprar() -> bool:
	if comprado:
		return false
	if not Grana.gastar(PRECO_COLETE):
		return false
	comprado = true
	return true

static func fator_duracao() -> float:
	if comprado:
		return REDUCAO_ASSALTO
	return 1.0
