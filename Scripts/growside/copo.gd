extends RefCounted
class_name CopoDoPandao

## Copo do pandão: R$380 na Loja do celular. O copo grossinho que o
## Pandão pede no balcão do baile — o copo lota, os amigos do Pandão
## chegam junto e todo mundo paga 20% a mais pela brisa premium.

const PRECO_COPO := 380
const BONUS_BAILE := 0.2

static var comprado := false

static func comprar() -> bool:
	if comprado:
		return false
	if not Grana.gastar(PRECO_COPO):
		return false
	comprado = true
	return true

static func fator_baile() -> float:
	if comprado:
		# Fatia 173 (Banquinho Dobrável): sentou no banquinho, chegou gente junto.
		return 1.0 + BONUS_BAILE + BanquinhoDobravel.bonus_extra() + CopoTermicoDoBaile.bonus_extra()
	return 1.0
