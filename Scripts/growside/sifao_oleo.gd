extends RefCounted
class_name SifaoDoOleo

## Fatia 689: cada visita rende +R$11
## o sifao que escondia a sujeira de todo mundo

const PRECO_SIFAO := 925
const GORJETA_SIFAO := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_SIFAO):
		return false
	comprada = true
	return true

static func gorjeta_sifao() -> int:
	if comprada:
		return GORJETA_SIFAO
	return 0
