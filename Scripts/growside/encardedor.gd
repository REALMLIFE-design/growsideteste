extends RefCounted
class_name EncardedorDoFio

## Fatia 196: o encardedor do fio, comprado na Loja por R$220: o
## pedacinho de fio vermelho amarrado na caixinha da rifa — junto
## com o bilhete do compadre, o sorteio do set cai em 45% das rifas
## em vez de 40%. Fio vermelho é sorte de gente antiga.

const PRECO_ENCARGEIRO := 220
const CHANCE_EXTRA := 0.05

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_ENCARGEIRO):
		return false
	comprada = true
	return true

static func chance_extra() -> float:
	if comprada:
		return CHANCE_EXTRA
	return 0.0
