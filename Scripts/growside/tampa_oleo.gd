extends RefCounted
class_name TampaDoOleo

## Fatia 676: cada visita rende +R$11
## a tampa que nunca deixou o po entrar

const PRECO_TAMPA := 886
const GORJETA_TAMPA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_TAMPA):
		return false
	comprada = true
	return true

static func gorjeta_tampa() -> int:
	if comprada:
		return GORJETA_TAMPA
	return 0
