class_name PingaDoCaldoDoBar
extends RefCounted

## Fatia 3278: pinga de nogueira que o tio pinga no caldo da ressaca

const PRECO_PINGACALDO := 8683
const GORJETA_PINGACALDO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PINGACALDO)
	comprada = true

static func gorjeta_pingacaldo() -> int:
	return GORJETA_PINGACALDO if comprada else 0
