class_name OmbreiraDaGaleriaDaEsquina
extends RefCounted

## Fatia 2159: a ombreira da galeria da esquina segurava a chuva na entrada de sempre e cada visita rendia prata

const PRECO_OMBGALERIA := 5326
const GORJETA_OMBGALERIA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_OMBGALERIA)
	comprada = true

static func gorjeta_ombgaleria() -> int:
	return GORJETA_OMBGALERIA if comprada else 0
