extends RefCounted
class_name AmpolaDoIsopor

## Fatia 209: a ampola do isopor, comprada na Loja por R$220: a
## ampola de gelo seco enterrada no meio do isopor que segura o frio
## até o fim do baile — cada pacote da adega rende +1 gelada a mais
## ainda. Frio que dura é lucro que dura.

const PRECO_AMPOLA := 220
const GELADA_EXTRA := 1

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_AMPOLA):
		return false
	comprada = true
	return true

static func gelada_extra() -> int:
	if comprada:
		return GELADA_EXTRA
	return 0
