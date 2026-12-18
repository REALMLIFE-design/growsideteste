class_name AlecrimDoCaldoDoBar
extends RefCounted

## Fatia 3323: Raminho de alecrim dentro do caldo do bar, perfume de serra que escapa pela porta aberta.

const PRECO_ALECRIMCALDO := 8818
const GORJETA_ALECRIMCALDO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ALECRIMCALDO)
	comprada = true

static func gorjeta_alecrimcaldo() -> int:
	return GORJETA_ALECRIMCALDO if comprada else 0
