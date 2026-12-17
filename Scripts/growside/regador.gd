extends RefCounted
class_name RegadorDeLatinha

## Fatia 176: o regador de latinha, comprado na Loja por R$170: o
## regador feito de latinha de cerveja furada que o Seu Dino encara
## como alta tecnologia do roçado — com a luva de jardinagem na mão,
## o cuidador tira 3 de brisa por ciclo do rocado em vez de 2.

const PRECO_REGADOR := 170
const BRISA_EXTRA := 1

static var comprado := false

static func comprar() -> bool:
	if comprado:
		return false
	if not Grana.gastar(PRECO_REGADOR):
		return false
	comprado = true
	return true

static func brisa_extra() -> int:
	if comprado:
		return BRISA_EXTRA
	return 0
