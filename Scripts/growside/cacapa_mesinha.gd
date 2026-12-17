extends RefCounted
class_name CacapaDaMesinha

## Fatia 223: a caçapa de veludo que o Nino encosta na Mesinha da
## Sorte, comprada na Loja por R$260: a moeda que cai na caçapa não
## some de vez — quando dá coroa, a casa devolve +R$10 de consolo
## pro fregues continuar na roda.

const PRECO_CACAPA := 260
const CONSOLO_EXTRA := 10

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_CACAPA):
		return false
	comprada = true
	return true

static func consolo_extra() -> int:
	if comprada:
		return CONSOLO_EXTRA
	return 0
