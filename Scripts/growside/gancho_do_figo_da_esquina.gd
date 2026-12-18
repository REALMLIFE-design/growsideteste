class_name GanchoDoFigoDaEsquina
extends RefCounted

## Fatia 3214: gancho de ferro onde a cesta do figo fica longe do cachorro

const PRECO_GANCHOFIGO := 8491
const GORJETA_GANCHOFIGO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_GANCHOFIGO)
	comprada = true

static func gorjeta_ganchofigo() -> int:
	return GORJETA_GANCHOFIGO if comprada else 0
