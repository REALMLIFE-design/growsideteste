class_name CachepoDeFlorDaEsquina
extends RefCounted

## Fatia 2079: o cachepo de flor da esquina enfeitou o muro da curva com a begonia viva de sempre e a visita que regou o cachepo de flor da esquina e cada visita rendia prata

const PRECO_CACHEPOFLOR := 5086
const GORJETA_CACHEPOFLOR := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CACHEPOFLOR)
	comprada = true

static func gorjeta_cachepoflor() -> int:
	return GORJETA_CACHEPOFLOR if comprada else 0
