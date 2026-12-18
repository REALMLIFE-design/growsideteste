class_name CascoDeBarrilDaAdega
extends RefCounted

## Fatia 2445: O casco de barril aposentado na entrada da adega, cortado ao meio e virando floreira, com as iniciais do fundador entalhadas.

const PRECO_cascobarr := 6184
const GORJETA_cascobarr := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_cascobarr)
	comprada = true

static func gorjeta_cascobarr() -> int:
	return GORJETA_cascobarr if comprada else 0
