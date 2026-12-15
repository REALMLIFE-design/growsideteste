extends RefCounted
class_name LancheiraDaVo

## Fatia 190: a lancheira da vó, comprada na Loja por R$260: a
## lancheira térmica que a vó mandou com a foto dela no bolso — com
## a lancheira, a marmita dura 5 minutos em vez de 3. Feijão quente
## é feijão que rende.

const PRECO_LANCHEIRA := 260
const DURACAO_EXTRA_MS := 120000

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_LANCHEIRA):
		return false
	comprada = true
	return true

static func duracao_extra() -> int:
	if comprada:
		return DURACAO_EXTRA_MS
	return 0
