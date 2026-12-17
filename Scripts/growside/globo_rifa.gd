extends RefCounted
class_name GloboDaRifa

## Fatia 668: cada visita rende +R$11
## o globo que embaralhava o destino

const PRECO_GLOBO := 862
const GORJETA_GLOBO := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_GLOBO):
		return false
	comprada = true
	return true

static func gorjeta_globo() -> int:
	if comprada:
		return GORJETA_GLOBO
	return 0
