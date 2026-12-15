extends RefCounted
class_name CanteiroDaFrente

## Fatia 208: o canteiro da frente, comprado na Loja por R$250: o
## canteiro extra na porta do trailer, onde a muda cresce com sol de
## manha — a colheita do quintal rende +1 brisa a mais ainda. Quem
## cuida da frente da casa colhe duas vezes.

const PRECO_CANTEIRO := 250
const BRISA_EXTRA := 1

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_CANTEIRO):
		return false
	comprada = true
	return true

static func brisa_extra() -> int:
	if comprada:
		return BRISA_EXTRA
	return 0
