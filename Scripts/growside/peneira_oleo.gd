extends RefCounted
class_name PeneiraDoOleo

## Fatia 598: a peneira de tela fina que coa
## o oleo usado antes de voltar pro tambor,
## comprada por R$652: cada revisao
## rende +R$11 da reciclagem limpa.

const PRECO_PENEIRA := 652
const GORJETA_PENEIRA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_PENEIRA):
		return false
	comprada = true
	return true

static func gorjeta_peneira() -> int:
	if comprada:
		return GORJETA_PENEIRA
	return 0
