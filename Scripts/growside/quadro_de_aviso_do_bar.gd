class_name QuadroDeAvisoDoBar
extends RefCounted

## Fatia 2638: o quadro de aviso do bar, cheio de bilhete de futebol, recado de emprego e propaganda de bandinha

const PRECO_QUADROAVISO := 6763
const GORJETA_QUADROAVISO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_QUADROAVISO)
	comprada = true

static func gorjeta_quadroaviso() -> int:
	return GORJETA_QUADROAVISO if comprada else 0
