extends RefCounted
class_name FardoDoAtacado

## Fatia 143: o fardo do atacado, comprado na Loja por R$320: papelão
## duplo, fita grossa, pacote fechado no pesinho — o grande cliente
## paga R$22 a unidade no lote em vez de R$18.

const PRECO_FARDO := 320
const PRECO_COM_FARDO := 22
const PRECO_PADRAO := 18

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_FARDO):
		return false
	comprada = true
	return true

static func preco_por_unidade() -> int:
	if comprada:
		return PRECO_COM_FARDO + CaixaDaPaleteira.preco_extra()
	return LoteDoAtacado.PRECO_POR_UNIDADE
