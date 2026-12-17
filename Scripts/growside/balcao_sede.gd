extends RefCounted
class_name BalcaoDaSede

## Fatia 685: cada visita rende +R$11
## o balcao onde a conversa rendia mais que a TV

const PRECO_BALCAO_SEDE := 913
const GORJETA_BALCAO_SEDE := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_BALCAO_SEDE):
		return false
	comprada = true
	return true

static func gorjeta_balcao_sede() -> int:
	if comprada:
		return GORJETA_BALCAO_SEDE
	return 0
