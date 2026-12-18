class_name CoadorDePanoDoBar
extends RefCounted

## Fatia 2008: o coador de pano do bar peneirou o café da tarde com o gotejar devagar de sempre e o fregues que esperou o coador de pano do bar bebeu o cafezinho na temperatura certa e cada visita rendia prata

const PRECO_COADORPANO := 4873
const GORJETA_COADORPANO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COADORPANO)
	comprada = true

static func gorjeta_coadorpano() -> int:
	return GORJETA_COADORPANO if comprada else 0
