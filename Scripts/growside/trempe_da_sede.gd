extends RefCounted
class_name TrempeDaSede

## Fatia 802: cada visita rende +R$11
## o trempe de ferro que segurava a panela grande no fogo da sede

const PRECO_TREMPE := 1264
const GORJETA_TREMPE := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_TREMPE):
		return false
	comprada = true
	return true

static func gorjeta_trempe() -> int:
	if comprada:
		return GORJETA_TREMPE
	return 0
