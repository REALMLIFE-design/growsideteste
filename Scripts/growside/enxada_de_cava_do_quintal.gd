class_name EnxadaDeCavaDoQuintal
extends RefCounted

## Fatia 3712: Enxada de Cava do Quintal, A enxada de cava do quintal abria os canteiros para o cultivo da tarde..

const PRECO_CAVA := 9375
const GORJETA_CAVA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CAVA)
	comprada = true

static func gorjeta_cava() -> int:
	return GORJETA_CAVA if comprada else 0
