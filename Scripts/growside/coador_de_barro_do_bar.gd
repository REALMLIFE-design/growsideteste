class_name CoadorDeBarroDoBar
extends RefCounted

## Fatia 2348: coador de barro coava o café grosso e cada visita rendia prata

const PRECO_COADBARRO := 5893
const GORJETA_COADBARRO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COADBARRO)
	comprada = true

static func gorjeta_coadbarro() -> int:
	return GORJETA_COADBARRO if comprada else 0
