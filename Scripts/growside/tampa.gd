extends RefCounted
class_name TampaDaPanela

## Fatia 187: a tampa da panela, comprada na Loja por R$210: a tampa
## de vidro com furo que o compadre achou no ferro-velho — com a
## tampa, o oleo apura limpo e o comprador do Baile paga R$10 a mais
## por unidade. Oleo tampado nao perde aroma, fregues paga o aroma.

const PRECO_TAMPA := 210
const PRECO_EXTRA := 10

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_TAMPA):
		return false
	comprada = true
	return true

static func preco_extra() -> int:
	if comprada:
		return PRECO_EXTRA
	return 0
