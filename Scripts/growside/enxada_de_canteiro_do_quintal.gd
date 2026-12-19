class_name EnxadaDeCanteiroDoQuintal
extends RefCounted

## Fatia 3863: Enxada de Canteiro do Quintal, A enxada de canteiro do quintal abria os canteiros da dona..

const PRECO_CANTEIRO_3863 := 9526
const GORJETA_CANTEIRO_3863 := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CANTEIRO_3863)
	comprada = true

static func gorjeta_canteiro_3863() -> int:
	return GORJETA_CANTEIRO_3863 if comprada else 0
