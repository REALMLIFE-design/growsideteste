extends RefCounted
class_name PeneiraDaLavagem

## Fatia 302: a peneira de arame que o Nino usa pra coar a espuma
## da lavagem, comprada no celular por R$240: lavar a grana deixa
## +R$22 de sobra no fundo do balde.

const PRECO_PENEIRA := 240
const SOBRA_POR_LAVAGEM := 22

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_PENEIRA):
		return false
	comprada = true
	return true

static func sobra_lavagem() -> int:
	if comprada:
		return SOBRA_POR_LAVAGEM
	return 0
