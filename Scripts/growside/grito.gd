extends RefCounted
class_name GritoDaPraca

## Grito da praca: R$260 na Loja do celular. O Levi aprende o grito
## de pregao que abre fila na hora do rush — quando a cidade enche,
## a venda na rua paga 80% a mais em vez dos 50% de sempre.

const PRECO_GRITO := 260
const BONUS_RUSH_GRITO := 0.8

static var comprado := false

static func comprar() -> bool:
	if comprado:
		return false
	if not Grana.gastar(PRECO_GRITO):
		return false
	comprado = true
	return true

static func bonus_rush() -> float:
	if comprado:
		# Fatia 165 (Megafone da Praça): com o megafone, o grito alcança a quadra inteira.
		return BONUS_RUSH_GRITO + MegafoneDaPraca.bonus_extra()
	return Eventos.BONUS_RUSH
