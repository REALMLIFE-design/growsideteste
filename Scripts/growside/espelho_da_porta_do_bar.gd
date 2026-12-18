class_name EspelhoDaPortaDoBar
extends RefCounted

## Fatia 1938: o espelho da porta do bar devolvia o peixe antes de entrar e o fregues que conferia o espelho da porta do bar arrumava a gola da camisa pra rodada da noite e cada visita rendia prata

const PRECO_espelhoporta := 4663
const GORJETA_espelhoporta := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_espelhoporta)
	comprada = true

static func gorjeta_espelhoporta() -> int:
	return GORJETA_espelhoporta if comprada else 0
