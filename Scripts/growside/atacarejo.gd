extends RefCounted
class_name AtacarejoDoDede

## Atacarejo do Dede: R$240 na Loja do celular. Compra direto do
## caixa atrás do balcão: cada semente comprada no Mercado da Brisa
## sai 15% mais barata — o Dede fura o preço pra quem é parceiro.

const PRECO_ATA := 240
const DESCONTO_ATA := 0.15

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_ATA):
		return false
	comprada = true
	return true

static func preco_semente() -> int:
	if comprada:
		return int(MercadoDaBrisa.PRECO_SEMENTE * (1.0 - DESCONTO_ATA))
	return MercadoDaBrisa.PRECO_SEMENTE
