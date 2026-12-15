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
		return CHANCE_EXTRA
	return RifaDoSet.CHANCE_GANHAR
