class_name FaixaDeOfertaDaEsquina
extends RefCounted

## Fatia 2254: faixa de oferta que atravessava a calcada e cada visita rendia prata

const PRECO_FAIXAOFER := 5611
const GORJETA_FAIXAOFER := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FAIXAOFER)
	comprada = true

static func gorjeta_faixaofer() -> int:
	return GORJETA_FAIXAOFER if comprada else 0
