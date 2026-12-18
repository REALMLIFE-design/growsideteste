class_name ForroDoFigoDaEsquina
extends RefCounted

## Fatia 3364: O forro de jornal dentro da caixa do figo, papel velho que embala a fruta como berco.

const PRECO_FORROFIGO := 8941
const GORJETA_FORROFIGO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FORROFIGO)
	comprada = true

static func gorjeta_forrofigo() -> int:
	return GORJETA_FORROFIGO if comprada else 0
