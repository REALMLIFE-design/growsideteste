class_name VitrineDeDoceDoPonto
extends RefCounted

## Fatia 2267: vitrine de doce que olho da crianca e cada visita rendia prata

const PRECO_VITRINEDOCE := 5650
const GORJETA_VITRINEDOCE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_VITRINEDOCE)
	comprada = true

static func gorjeta_vitrinedoce() -> int:
	return GORJETA_VITRINEDOCE if comprada else 0
