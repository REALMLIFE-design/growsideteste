extends RefCounted
class_name PassadeiraDoZelador

## Fatia 364: a passadeira encerada que o Levi pegou emprestada
## do sindicato e nunca devolveu, comprada no celular por R$230:
## o corredor fica lustroso e cada zelada aprovada rende o gorjeta do polido.

const PRECO_PASSADEIRA := 230
const GORJETA_POR_ZELADA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_PASSADEIRA):
		return false
	comprada = true
	return true

static func ronda_polido() -> int:
	if comprada:
		return GORJETA_POR_ZELADA
	return 0
