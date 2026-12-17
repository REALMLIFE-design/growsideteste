extends RefCounted
class_name TrevozinhoDaSorte

## Fatia 835: cada visita rende +R$11
## o trevozinho de plástico que a vovó deixava no painel pra sorte nunca sair do carro

const PRECO_TREVOZINHO := 1363
const GORJETA_TREVOZINHO := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_TREVOZINHO):
		return false
	comprada = true
	return true

static func gorjeta_trevozinho() -> int:
	if comprada:
		return GORJETA_TREVOZINHO
	return 0
