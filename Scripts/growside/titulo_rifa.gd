extends RefCounted
class_name TituloDaRifa

## Fatia 694: cada visita rende +R$11
## o titulo que so saia quando dava

const PRECO_TITULO := 940
const GORJETA_TITULO := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_TITULO):
		return false
	comprada = true
	return true

static func gorjeta_titulo() -> int:
	if comprada:
		return GORJETA_TITULO
	return 0
