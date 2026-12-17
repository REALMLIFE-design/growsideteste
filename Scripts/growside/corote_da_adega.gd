extends RefCounted
class_name CoroteDaAdega

## Fatia 857: cada visita rende +R$11
## o corotinho gelado que a adega guardava pra quem pagava a fiado e voltava honrado

const PRECO_COROTE := 1429
const GORJETA_COROTE := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_COROTE):
		return false
	comprada = true
	return true

static func gorjeta_corote() -> int:
	if comprada:
		return GORJETA_COROTE
	return 0
