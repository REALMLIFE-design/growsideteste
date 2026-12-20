extends RefCounted
class_name BagDeLona

## Bag de lona amarrada na moto: R$290 na Loja do celular. A bag
## reforçada que o compadre do grau doa pro Levi — pacote chega
## inteiro e o fregues da madrugada paga gorjeta em dobro: o
## bonus do Farol de LED sobe de R$25 pra R$50 por entrega.

const PRECO_BAG := 290
const FATOR_BONUS := 2.0

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_BAG):
		return false
	comprada = true
	return true

static func fator_farol() -> float:
	if comprada:
		return FATOR_BONUS
	return 1.0
