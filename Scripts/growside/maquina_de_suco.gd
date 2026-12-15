extends RefCounted
class_name MaquinaDeSuco

## Fatia 322: a maquininha de suco de laranja que a Dona Sol deixou na
## copa, comprada no celular por R$230: cada entrega rende o copo de
## suco que a freguesia paga na hora.

const PRECO_MAQUINA := 230
const COPO_POR_ENTREGA := 12

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_MAQUINA):
		return false
	comprada = true
	return true

static func copo_suco() -> int:
	if comprada:
		return COPO_POR_ENTREGA
	return 0
