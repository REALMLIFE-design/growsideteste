extends RefCounted
class_name GeladeiraDoTrailer

## Fatia 216: a geladeira velha que o Levi compra na Loja por R$250
## e encosta do lado do colchao — com a marmita guardada gelada, o
## corpo aproveita o feijao melhor: regenera +2 de vida/s a mais
## enquanto a marmita estiver ativa.

const PRECO_GELADEIRA := 250
const REGEN_GELADA := 2.0

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_GELADEIRA):
		return false
	comprada = true
	return true

static func regen_extra() -> float:
	if comprada and MarmitaDaVo.ativa():
		return REGEN_GELADA
	return 0.0
