extends RefCounted
class_name GeloPremiumDaFesta

## Fatia 181: o gelo premium da festa, comprado na Loja por R$260: o
## saco importado que o dono do bar separa escondido pro Levi —
## junto com o gelo seco, a gelada vira atração do baile: sai por
## R$60 em vez de R$45. Frio de marca, fregues não reclama.

const PRECO_PREMIUM := 260
const PRECO_EXTRA := 15

static var comprado := false

static func comprar() -> bool:
	if comprado:
		return false
	if not Grana.gastar(PRECO_PREMIUM):
		return false
	comprado = true
	return true

static func preco_extra() -> int:
	if comprado:
		return PRECO_EXTRA
	return 0
