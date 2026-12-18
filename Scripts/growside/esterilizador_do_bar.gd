class_name EsterilizadorDoBar
extends RefCounted

## Fatia 1498: o esterilizador de copo no balcão do bar lavava o copo na hora e a visita que via o copo fervendo no esterilizador pedia a gelada com confiança dobrada e cada visita rendia prata

const PRECO_esterilizador := 3343
const GORJETA_esterilizador := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_esterilizador)
	comprada = true

static func gorjeta_esterilizador() -> int:
	return GORJETA_esterilizador if comprada else 0
