class_name AipimDoCaldoDoBar
extends RefCounted

## Fatia 3308: Aipim cozido que acompanha o caldo do bar, macio que se desmancha no prato fundo.

const PRECO_AIPIMCALDO := 8773
const GORJETA_AIPIMCALDO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_AIPIMCALDO)
	comprada = true

static func gorjeta_aipimcaldo() -> int:
	return GORJETA_AIPIMCALDO if comprada else 0
