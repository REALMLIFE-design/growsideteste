extends RefCounted
class_name BanquinhoDobravel

## Fatia 173: o banquinho dobrável, comprado na Loja por R$230: o
## banquinho de praia que o Pandão desdobra no meio da roda — sentou,
## chegou gente junto, a fila senta do lado: com o copo do pandão
## girando, a brisa premium do baile paga 30% a mais em vez de 20%.

const PRECO_BANQUINHO := 230
const BONUS_EXTRA := 0.10

static var comprado := false

static func comprar() -> bool:
	if comprado:
		return false
	if not Grana.gastar(PRECO_BANQUINHO):
		return false
	comprado = true
	return true

static func bonus_extra() -> float:
	if comprado:
		return BONUS_EXTRA
	return 0.0
