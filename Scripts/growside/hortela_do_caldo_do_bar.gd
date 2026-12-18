class_name HortelaDoCaldoDoBar
extends RefCounted

## Fatia 3328: Folha de hortela no caldo do bar, frescor que sobe junto com o vapor da panela grande.

const PRECO_HORTELACALDO := 8833
const GORJETA_HORTELACALDO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_HORTELACALDO)
	comprada = true

static func gorjeta_hortalacaldo() -> int:
	return GORJETA_HORTELACALDO if comprada else 0
