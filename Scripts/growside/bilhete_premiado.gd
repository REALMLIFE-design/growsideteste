extends RefCounted
class_name BilhetePremiado

## Bilhete premiado: R$300 na Loja do celular. O bilhete com o dedo
## sujo de giz que o cara da rifa guarda pro compadre — com ele, a
## chance do sorteio do set sobe de 25% pra 40%.

const PRECO_BILHETE := 300
const CHANCE_EXTRA := 0.4

static var comprado := false

static func comprar() -> bool:
	if comprado:
		return false
	if not Grana.gastar(PRECO_BILHETE):
		return false
	comprado = true
	return true

static func chance() -> float:
	if comprado:
		# Fatia 169 (Palpite do Cara): com o palpite, o sorteio já sai sabendo.
		return CHANCE_EXTRA + PalpiteDoCara.chance_bonus()
	return RifaDoSet.CHANCE_GANHAR
