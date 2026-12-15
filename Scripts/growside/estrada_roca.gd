class_name EstradaDaRoca
extends RefCounted

## Estrada da Roça: R$220 na Loja do celular. O atalho de terra
## batida que encurta a viagem: cada encomenda da roça entregue
## sem apreensão rende +R$15 de frete economizado.

const PRECO_ESTRADA := 220
const FRETE_POR_ENTREGA := 15

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_ESTRADA):
		return false
	comprada = true
	return true

static func frete() -> int:
	if comprada:
		return FRETE_POR_ENTREGA
	return 0
