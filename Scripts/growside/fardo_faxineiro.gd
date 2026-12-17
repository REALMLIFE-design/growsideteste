class_name FardoDoFaxineiro
extends RefCounted

## Fardo do Faxineiro: R$230 na Loja do celular. O fardo de
## panos do faxineiro: quando a faxina do ponto sai aprovada,
## o menino ganha +R$10 de gorjeta limpa do chefe.

const PRECO_FARDO := 230
const GORJETA_POR_FAXINA := 10

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_FARDO):
		return false
	comprada = true
	return true

static func gorjeta() -> int:
	if comprada:
		return GORJETA_POR_FAXINA
	return 0
