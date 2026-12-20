extends RefCounted
class_name CaixaDoFiado

## Fatia 308: a caixa de fósforo que o Levi deixa em cima do
## caderninho de fiado, comprada no celular por R$210: cada cobrança
## em atraso apaga mais R$15 da dívida com a mesada da caixinha.

const PRECO_CAIXA := 210
const APAGAR_POR_COBRANCA := 15

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_CAIXA):
		return false
	comprada = true
	return true

static func apagar_cobranca() -> int:
	if comprada:
		return APAGAR_POR_COBRANCA
	return 0
