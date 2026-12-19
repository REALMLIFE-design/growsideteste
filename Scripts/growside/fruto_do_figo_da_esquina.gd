class_name FrutoDoFigoDaEsquina
extends RefCounted

## Fatia 3404: O figo roxo da esquina, doce de pelle fina, que a molecada coloca no poleiro e a dona finge não ver.

const PRECO_FRUTOFIGO := 9061
const GORJETA_FRUTOFIGO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FRUTOFIGO)
	comprada = true

static func gorjeta_frutofigo() -> int:
	return GORJETA_FRUTOFIGO if comprada else 0
