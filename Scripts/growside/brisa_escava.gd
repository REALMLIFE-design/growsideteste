extends RefCounted
class_name BrisaDaEscava

## Fatia 246: a pá enferrujada comprada na Loja por R$220.
## Cavar a terra da Vo rende mais: quem mexe na terra acha coisa —
## cada escavada certa do minigame rende +1 brisa no bolso.

const PRECO_PA := 220
const BRISA_ESCAVA := 1

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_PA):
		return false
	comprada = true
	return true

static func brisa_escava() -> int:
	if comprada:
		return BRISA_ESCAVA
	return 0
