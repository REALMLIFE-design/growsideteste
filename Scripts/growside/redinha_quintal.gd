extends RefCounted
class_name RedinhaDoQuintal

## Fatia 671: cada visita rende +R$11
## a redinha que pescava o almoco do domingo

const PRECO_REDINHA := 871
const GORJETA_REDINHA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_REDINHA):
		return false
	comprada = true
	return true

static func gorjeta_redinha() -> int:
	if comprada:
		return GORJETA_REDINHA
	return 0
