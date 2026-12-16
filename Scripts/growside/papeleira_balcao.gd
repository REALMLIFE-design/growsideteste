extends RefCounted
class_name PapeleiraDoBalcao

## Fatia 472: a papeleira de lata que o Seu Bento pendura
## atrás do balcão do fiado, comprada por R$296: cada
## quitação com a folha arrumada rende +R$10 da papelada em dia.

const PRECO_PAPELEIRA := 296
const GORJETA_PAPELEIRA := 10

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_PAPELEIRA):
		return false
	comprada = true
	return true

static func gorjeta_papeleira() -> int:
	if comprada:
		return GORJETA_PAPELEIRA
	return 0
