extends RefCounted
class_name CamisetaDoSet

## Fatia 142: a camiseta do set, comprada na Loja por R$240: no
## uniforme da quebrada, cliente entende o rolê e não guarda mágoa —
## a rua satura 0.03 de demanda por venda em vez de 0.05.

const PRECO_CAMISETA := 240
const SATURACAO_COM_CAMISETA := 0.03
const SATURACAO_PADRAO := 0.05

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_CAMISETA):
		return false
	comprada = true
	return true

static func saturacao_por_venda() -> float:
	if comprada:
		return SATURACAO_COM_CAMISETA
	return PrecoDaRua.SATURACAO_POR_VENDA
