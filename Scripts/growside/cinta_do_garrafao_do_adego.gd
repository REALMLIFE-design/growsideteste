class_name CintaDoGarrafaoDoAdego
extends RefCounted

## Fatia 3325: A cinta de couro que abraça o garrafa-o do adego, firmando o vidro pesado na mao do garcom.

const PRECO_CINTAGARRAFAO := 8824
const GORJETA_CINTAGARRAFAO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CINTAGARRAFAO)
	comprada = true

static func gorjeta_cintagarrafao() -> int:
	return GORJETA_CINTAGARRAFAO if comprada else 0
