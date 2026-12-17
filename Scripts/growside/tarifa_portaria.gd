class_name TarifaDaPortaria
extends RefCounted

## Tarifa da Portaria: R$210 na Loja do celular. A gorjeta da
## portaria do prédio da Dona Sol: cada entrega paga a tarifa de
## +R$8 direto no bolso.

const PRECO_TARIFA := 210
const GORJETA_POR_ENTREGA := 8

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_TARIFA):
		return false
	comprada = true
	return true

static func gorjeta() -> int:
	if comprada:
		return GORJETA_POR_ENTREGA
	return 0
