extends RefCounted
class_name DadoDaSorte

## Fatia 600: o dado de osso polido que a
## vovo deixou no balcao, comprado por R$658:
## cada visita rende +R$11 do fregues
## que aposta na quina do numero.

const PRECO_DADO := 658
const GORJETA_DADO := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_DADO):
		return false
	comprada = true
	return true

static func gorjeta_dado() -> int:
	if comprada:
		return GORJETA_DADO
	return 0
