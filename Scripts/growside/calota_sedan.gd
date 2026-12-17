class_name CalotaDoSedan
extends RefCounted

## Calota do Sedan: R$250 na Loja do celular. As calotas cromadas
## do sedan: quando compra o carro da garagem, o cambista da
## esquina devolve +R$40 de rebate pelas rodas brilhando.

const PRECO_CALOTA := 250
const REBATE_POR_CARRO := 40

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_CALOTA):
		return false
	comprada = true
	return true

static func rebate() -> int:
	if comprada:
		return REBATE_POR_CARRO
	return 0
