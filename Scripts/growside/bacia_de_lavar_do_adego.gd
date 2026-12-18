class_name BaciaDeLavarDoAdego
extends RefCounted

## Fatia 2750: a bacia de lavar do adego era de esmalte branco lascado e a visita que lavava a poeira da estrada levava a toalhinha limpa do prego da parede e cada visita rendia prata

const PRECO_BACIA := 7099
const GORJETA_BACIA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BACIA)
	comprada = true

static func gorjeta_bacia() -> int:
	return GORJETA_BACIA if comprada else 0
