class_name CevadaDoCaldoDoBar
extends RefCounted

## Fatia 3303: Punhado de cevada que engrossa o caldo do bar, cozido devagar no fogo baixo da manha.

const PRECO_CEVADACALDO := 8758
const GORJETA_CEVADACALDO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CEVADACALDO)
	comprada = true

static func gorjeta_cevadacaldo() -> int:
	return GORJETA_CEVADACALDO if comprada else 0
