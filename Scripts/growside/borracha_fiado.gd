class_name BorrachaDoFiado
extends RefCounted

## Borracha do Fiado: R$250 na Loja do celular. A borracha
## branquinha do caderninho: quando a cobrança bate na porta,
## ela apaga parte da dívida que cresceu no atraso.

const PRECO_BORRACHA := 250
const DESCONTO_POR_COBRANCA := 20

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_BORRACHA):
		return false
	comprada = true
	return true

static func apagar() -> int:
	if comprada:
		return DESCONTO_POR_COBRANCA
	return 0
