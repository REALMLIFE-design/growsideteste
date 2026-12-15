extends RefCounted
class_name ContratoDaDona

## Contrato de exclusividade com a Dona Sol: aperto de mao e R$400
## assinado na porta da Casa. A partir dai a freguesa paga R$40 por
## unidade — fidelidade vale caro pra quem entrega sempre. Assinatura
## unica, sem mensalidade: contrato de rua se cumpre, nao se renova.

const PRECO_CONTRATO := 400
const PRECO_POR_UNIDADE_CONTRATO := 40

static var assinado := false

static func assinar() -> bool:
	if assinado:
		return false
	if not Grana.gastar(PRECO_CONTRATO):
		return false
	assinado = true
	return true

static func preco_unidade() -> int:
	if assinado:
		return PRECO_POR_UNIDADE_CONTRATO
	return ClienteVip.PRECO_POR_UNIDADE
