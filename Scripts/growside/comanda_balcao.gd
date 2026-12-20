extends RefCounted
class_name ComandaDoBalcao

## Fatia 200: a comanda do balcão, comprada na Loja por R$270: o
## bloquinho de pedidos que o Levi deixa no balcão do baile — cada
## pedido fechado no beat faz a equipe inteira subir +1 de vínculo
## extra. Quem serve balcão cheio chega em casa amigo do chefe.

const PRECO_COMANDA := 270
const VINCULO_EXTRA := 1

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_COMANDA):
		return false
	comprada = true
	return true

static func vinculo_extra() -> int:
	if comprada:
		return VINCULO_EXTRA
	return 0
