extends RefCounted
class_name CaixaSomDaBanca

## Fatia 563: a caixa de som que anima a prosa
## da banca com o baile antigo de manha, comprada
## por R$547: cada conversa da banca rende +R$11
## da gorjeta da prosa animada.

const PRECO_CAIXA_SOM := 547
const GORJETA_CAIXA_SOM := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_CAIXA_SOM):
		return false
	comprada = true
	return true

static func gorjeta_caixa_som() -> int:
	if comprada:
		return GORJETA_CAIXA_SOM
	return 0
