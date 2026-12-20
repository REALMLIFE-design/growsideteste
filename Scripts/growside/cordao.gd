extends RefCounted
class_name CordaoDeOuro

## Cordão de ouro: R$450 na Loja do celular. O cordão que o Levi
## ostenta na Mesinha da Sorte — quem chega ostentando aposta mais
## alto: quando dá cara, o prêmio paga 2,5× em vez do dobro.

const PRECO_CORDAO := 450
const MULTIPLO_PREMIO := 2.5

static var comprado := false

static func comprar() -> bool:
	if comprado:
		return false
	if not Grana.gastar(PRECO_CORDAO):
		return false
	comprado = true
	return true

static func multiplicador() -> float:
	if comprado:
		return MULTIPLO_PREMIO
	return 2.0
