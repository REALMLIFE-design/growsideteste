class_name ManteigaDoCaldoDoBar
extends RefCounted

## Fatia 3263: colherada de manteiga que o tio joga no caldo no fim

const PRECO_MANTEIGACALDO := 8638
const GORJETA_MANTEIGACALDO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_MANTEIGACALDO)
	comprada = true

static func gorjeta_manteigacaldo() -> int:
	return GORJETA_MANTEIGACALDO if comprada else 0
