class_name CestoDoFigoDaEsquina
extends RefCounted

## Fatia 3179: cesto palhado onde o figo descansa na sombra do toldo

const PRECO_CESTOFIGO := 8386
const GORJETA_CESTOFIGO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CESTOFIGO)
	comprada = true

static func gorjeta_cestofigo() -> int:
	return GORJETA_CESTOFIGO if comprada else 0
