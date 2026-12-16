extends RefCounted
class_name CoelhoDaSorte

## Fatia 665: cada visita rende +R$11
## o coelho que saia do chapeu na hora certa

const PRECO_COELHO := 853
const GORJETA_COELHO := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_COELHO):
		return false
	comprada = true
	return true

static func gorjeta_coelho() -> int:
	if comprada:
		return GORJETA_COELHO
	return 0
