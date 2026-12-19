class_name MartelinhoDoBar
extends RefCounted

## Fatia 2733: o martelinho do bar ajeitava a cadeira bamba do balcão e a visita que pedia o martelinho emprestado voltava com a frase pronta e cada visita rendia prata

const PRECO_MARTELINHO := 7048
const GORJETA_MARTELINHO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_MARTELINHO)
	comprada = true

static func gorjeta_martelinho() -> int:
	return GORJETA_MARTELINHO if comprada else 0
