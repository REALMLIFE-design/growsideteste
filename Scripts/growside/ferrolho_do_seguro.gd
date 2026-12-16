extends RefCounted
class_name FerrolhoDoSeguro

## Fatia 886: cada visita rende +R$11
## o ferrolho enferrujado que fechava o cofre da apolice a chave perdida

const PRECO_FERROLHO := 1516
const GORJETA_FERROLHO := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_FERROLHO):
		return false
	comprada = true
	return true

static func gorjeta_ferrolho() -> int:
	if comprada:
		return GORJETA_FERROLHO
	return 0
