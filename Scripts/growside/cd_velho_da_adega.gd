class_name CdVelhoDaAdega
extends RefCounted

## Fatia 2355: cd velho tocava o piseiro da tarde e cada visita rendia prata

const PRECO_CDVELHO := 5914
const GORJETA_CDVELHO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CDVELHO)
	comprada = true

static func gorjeta_cdvelho() -> int:
	return GORJETA_CDVELHO if comprada else 0
