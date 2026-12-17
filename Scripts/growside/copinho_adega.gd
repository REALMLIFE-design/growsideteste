extends RefCounted
class_name CopinhoDaAdega

## Fatia 424: o copinho de vidrinho emprestado do baile, comprado no
## celular por R$220: servindo a gelada no copinho certo, cada venda
## da adega rende +R$9 de gorjeta do bebum que elogia o copo.

const PRECO_COPINHO := 220
const GORJETA_COPINHO := 9

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_COPINHO):
		return false
	comprada = true
	return true

static func gorjeta_copinho() -> int:
	if comprada:
		return GORJETA_COPINHO
	return 0
