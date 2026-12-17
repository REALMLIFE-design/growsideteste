extends RefCounted
class_name SeloDaApolice

## Fatia 139: o selo da apólice, comprado na Loja por R$180: o
## correto do Banco carimba a apólice com o selo de cobertura cheia
## e a zefa da polícia devolve 70% da perda em vez de 50%.

const PRECO_SELO := 180
const REEMBOLSO_COM_SELO := 0.7
const REEMBOLSO_PADRAO := 0.5

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_SELO):
		return false
	comprada = true
	return true

static func fator_reembolso() -> float:
	if comprada:
		return REEMBOLSO_COM_SELO
	return SeguroDoSet.REEMBOLSO_POR_PERDA
