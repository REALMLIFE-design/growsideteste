extends RefCounted
class_name CoolerDaAdega

## Fatia 220: o cooler de rodinhas que o Nino encosta no isopor da
## adega, comprado na Loja por R$230: gelada servida no copo direto
## do cooler vem com gosto de cuidado — cada venda de gelada paga
## +R$5 de gorjeta.

const PRECO_COOLER := 230
const GORJETA_EXTRA := 5

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_COOLER):
		return false
	comprada = true
	return true

static func gorjeta_extra() -> int:
	if comprada:
		return GORJETA_EXTRA
	return 0
