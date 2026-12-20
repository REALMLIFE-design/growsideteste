extends RefCounted
class_name LampiaoDoQuintal

## Lampião do quintal: R$340 na Loja do celular. O lampião de sódio
## que o Levi pendura na muda — a flor estica pra luz e a colheita
## paga +R$30 a mais em cada ciclo do canteiro.

const PRECO_LAMPIAO := 340
const BONUS_LUZ := 30

static var comprado := false

static func comprar() -> bool:
	if comprado:
		return false
	if not Grana.gastar(PRECO_LAMPIAO):
		return false
	comprado = true
	return true

static func bonus_luz() -> int:
	if comprado:
		return BONUS_LUZ
	return 0
