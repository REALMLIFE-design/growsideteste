class_name SalDoCaldoDoBar
extends RefCounted

## Fatia 3258: saleiro de lata que só o tio pode mexer no caldo

const PRECO_SALCALDO := 8623
const GORJETA_SALCALDO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_SALCALDO)
	comprada = true

static func gorjeta_salcaldo() -> int:
	return GORJETA_SALCALDO if comprada else 0
