extends RefCounted
class_name PrateleiraDoFiado

## Fatia 534: a prateleira de cima do caderninho de fiado
## onde os potes de mantimento ficam à vista, comprada por
## R$460: cada cobrança rende +R$11 da gorjeta do freguês
## que levou o mantimento da prateleira.

const PRECO_PRATELEIRA := 460
const GORJETA_PRATELEIRA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_PRATELEIRA):
		return false
	comprada = true
	return true

static func gorjeta_prateleira() -> int:
	if comprada:
		return GORJETA_PRATELEIRA
	return 0
