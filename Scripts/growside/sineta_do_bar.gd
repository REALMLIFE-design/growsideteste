class_name SinetaDoBar
extends RefCounted

## Fatia 1613: a sineta do bar anunciava a última dose da madrugada e a visita que ouvia a sineta pedia a dose da despedida e cada visita rendia prata

const PRECO_sineta := 3688
const GORJETA_sineta := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_sineta)
	comprada = true

static func gorjeta_sineta() -> int:
	return GORJETA_sineta if comprada else 0
