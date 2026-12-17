extends RefCounted
class_name CosturaDoTaxista

## Fatia 170: a costura do taxista, comprada na Loja por R$180: o
## forro que a costureira da praça cose no banco do táxi — poltrona
## nova cheira a vida nova: com o cartão fidelidade na mão, o taxista
## bate o martelo: a corrida sai R$8 em vez de R$12, a vida toda.

const PRECO_COSTURA := 180
const DESCONTO_EXTRA := 4

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_COSTURA):
		return false
	comprada = true
	return true

static func desconto_extra() -> int:
	if comprada:
		return DESCONTO_EXTRA
	return 0
