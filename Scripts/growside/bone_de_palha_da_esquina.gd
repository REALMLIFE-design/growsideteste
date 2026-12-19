class_name BoneDePalhaDaEsquina
extends RefCounted

## Fatia 3650: Bone de Palha da Esquina, O bone de palha da esquina protegia a banca do sol da tarde..

const PRECO_CHAPEU := 9313
const GORJETA_CHAPEU := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CHAPEU)
	comprada = true

static func gorjeta_chapeu() -> int:
	return GORJETA_CHAPEU if comprada else 0
