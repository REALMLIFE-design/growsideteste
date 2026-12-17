extends RefCounted
class_name PingenteDeOuro

## Fatia 156: o pingente de ouro da boca, comprado na Loja por R$310:
## a corrente fina que o ourives da feira fez sob medida. No pescoco,
## cada venda seguida da corrente da boca esquenta 15% em vez de 10%,
## e o teto do combo vai de +50% a +60% — a rua sabe quem ta corrente.

const PRECO_PINGENTE := 310
const PASSO_PINGENTE := 0.15
const TETO_PINGENTE := 1.6

static var no_pescoco := false

static func comprar() -> bool:
	if no_pescoco:
		return false
	if not Grana.gastar(PRECO_PINGENTE):
		return false
	no_pescoco = true
	return true
