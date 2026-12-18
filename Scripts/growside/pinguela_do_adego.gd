class_name PinguelaDoAdego
extends RefCounted

## Fatia 2825: a pinguela do adego pendurava no prego da parede depois do dia de trabalho e a visita que descalçava a pinguela na porta do adego entrava no sossego da casa e cada visita rendia prata

const PRECO_PINGUELA := 7324
const GORJETA_PINGUELA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PINGUELA)
	comprada = true

static func gorjeta_pinguela() -> int:
	return GORJETA_PINGUELA if comprada else 0
