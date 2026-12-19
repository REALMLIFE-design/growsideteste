class_name EnxadaDeJardimDoQuintal
extends RefCounted

## Fatia 3613: Enxada de Jardim do Quintal, A enxada de jardim do quintal preparava o canteiro para as mudas da tarde..

const PRECO_JARDIM := 9276
const GORJETA_JARDIM := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_JARDIM)
	comprada = true

static func gorjeta_jardim() -> int:
	return GORJETA_JARDIM if comprada else 0
