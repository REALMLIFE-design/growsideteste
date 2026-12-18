class_name MastroDaBandeiraDoPonto
extends RefCounted

## Fatia 2252: mastro da bandeira que anunciava promocao e cada visita rendia prata

const PRECO_MASTRO := 5605
const GORJETA_MASTRO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_MASTRO)
	comprada = true

static func gorjeta_mastro() -> int:
	return GORJETA_MASTRO if comprada else 0
