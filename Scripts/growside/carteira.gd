extends RefCounted
class_name CarteiraFalsa

## Carteira falsa: meia carteira de couro com nota de padaria dentro.
## R$400 na Loja do celular: na zefa, o Levi entrega a carteira falsa
## e a policia leva so 60% do que levaria da grana de verdade — 50%
## vira 30%. Com a cidade do Comendador a policia ja leva pouco; a
## falsa e pro resto do inicio da carreira.

const PRECO_CARTEIRA := 400
const FATOR_ZEFA := 0.6

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_CARTEIRA):
		return false
	comprada = true
	return true

static func fator_zefa() -> float:
	if comprada:
		return FATOR_ZEFA
	return 1.0
