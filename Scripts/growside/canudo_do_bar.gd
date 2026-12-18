class_name CanudoDoBar
extends RefCounted

## Fatia 1783: o canudo do bar sorteava a frase da semana dentro do copo e o fregues que puxava o canudo do bar mostrava a frase pra mesa e cada visita rendia prata

const PRECO_canudo := 4198
const GORJETA_canudo := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_canudo)
	comprada = true

static func gorjeta_canudo() -> int:
	return GORJETA_canudo if comprada else 0
