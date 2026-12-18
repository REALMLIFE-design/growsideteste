class_name CovaDaJabuticabaDoQuintal
extends RefCounted

## Fatia 3296: Cova de jabuticaba no quintal, frutinha escura que estala na boca e tinge o dedo de roxo.

const PRECO_COVAJABUTICABA := 8737
const GORJETA_COVAJABUTICABA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COVAJABUTICABA)
	comprada = true

static func gorjeta_gorjeta_covajabuticaba() -> int:
	return GORJETA_COVAJABUTICABA if comprada else 0
