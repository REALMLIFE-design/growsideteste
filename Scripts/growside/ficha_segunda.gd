extends RefCounted
class_name FichaDaSegunda

## Fatia 247: a ficha da segunda moeda, comprada na Loja por R$230.
## Quando o Amuleto da Madrinha vira a coroa em cara na segunda chance,
## o prêmio da virada paga +R$25 extra: moeda virada com fé vale mais.

const PRECO_FICHA := 230
const SEGUNDA_PAGA := 25

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_FICHA):
		return false
	comprada = true
	return true

static func segunda_paga() -> int:
	if comprada:
		return SEGUNDA_PAGA
	return 0
