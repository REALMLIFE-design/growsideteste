extends RefCounted
class_name CandeiaDaSorte

## Fatia 887: cada visita rende +R$11
## a candeia de querosene que alumbrava a mesa do jogo da sorte

const PRECO_CANDEIA := 1519
const GORJETA_CANDEIA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_CANDEIA):
		return false
	comprada = true
	return true

static func gorjeta_candeia() -> int:
	if comprada:
		return GORJETA_CANDEIA
	return 0
