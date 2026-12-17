extends RefCounted
class_name ChaveiroDoSindicatoDoFrete

## Fatia 186: o chaveiro do sindicato, comprado na Loja por R$190: o
## chaveiro de borracha com o carimbo da lista de fretes — com o nome
## na lista, o frete entregue no prazo paga R$10 a mais de gorjeta
## suja. Quem corre com a lista corre com o sindicato.

const PRECO_CHAVEIRO := 190
const GORJETA_EXTRA := 10

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_CHAVEIRO):
		return false
	comprada = true
	return true

static func gorjeta_extra() -> int:
	if comprada:
		return GORJETA_EXTRA
	return 0
