extends RefCounted
class_name CestaDaFeira

## Fatia 257: a cesta da feira, comprada na Loja por R$250.
## Cesta de palha que fica na barraca da feira: com a cesta na mão,
## o feirante joga um de brinde em cada saco — cada semente comprada
## no Mercado da Brisa vem com +1 de brinde.

const PRECO_CESTA := 250
const BRINDE_POR_SACO := 1

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_CESTA):
		return false
	comprada = true
	return true

static func brinde() -> int:
	if comprada:
		return BRINDE_POR_SACO
	return 0
