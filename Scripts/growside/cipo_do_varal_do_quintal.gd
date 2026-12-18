class_name CipoDoVaralDoQuintal
extends RefCounted

## Fatia 2011: o cipo do varal do quintal segurou a roupa da semana com a fibra trançada da mata e a visita que pendurou no cipo do varal do quintal estendeu o uniforme sem prego e cada visita rendia prata

const PRECO_CIPOVARAL := 4882
const GORJETA_CIPOVARAL := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CIPOVARAL)
	comprada = true

static func gorjeta_cipovaral() -> int:
	return GORJETA_CIPOVARAL if comprada else 0
