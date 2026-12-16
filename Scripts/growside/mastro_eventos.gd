extends RefCounted
class_name MastroDoEventos

## Fatia 758: cada visita rende +R$11
## o mastro que erguia a bandeira da festa e a rua inteira via de longe

const PRECO_MASTRO := 1132
const GORJETA_MASTRO := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_MASTRO):
		return false
	comprada = true
	return true

static func gorjeta_mastro() -> int:
	if comprada:
		return GORJETA_MASTRO
	return 0
