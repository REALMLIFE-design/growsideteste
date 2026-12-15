extends RefCounted
class_name CdQueimado

## Fatia 172: o CD queimado, comprado na Loja por R$150: a coletânea
## de funk gravada no aparelho de som do primo — com a caixa de gelo
## na esquina, o som do Sedan toca a playlist nova: a gorjeta do som
## ganha +R$15. Som novo, gorjeta nova.

const PRECO_CD := 150
const GORJETA_EXTRA := 15

static var comprado := false

static func comprar() -> bool:
	if comprado:
		return false
	if not Grana.gastar(PRECO_CD):
		return false
	comprado = true
	return true

static func gorjeta_extra() -> int:
	if comprado:
		return GORJETA_EXTRA
	return 0
