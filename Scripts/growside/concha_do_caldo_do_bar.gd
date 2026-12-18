class_name ConchaDoCaldoDoBar
extends RefCounted

## Fatia 2878: a concha do caldo do bar de lata servia o caldo verde da madrugada fria no prato fundo e a visita que tomava o caldo da concha esquenta a voz pra cantarolar e cada visita rendia prata

const PRECO_CONCHA := 7483
const GORJETA_CONCHA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CONCHA)
	comprada = true

static func gorjeta_concha() -> int:
	return GORJETA_CONCHA if comprada else 0
