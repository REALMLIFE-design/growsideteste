class_name RodoDoPisoDoAdego
extends RefCounted

## Fatia 2860: o rodo do piso do adego encostava no canto da parede depois da lavagem do fim do dia e a visita que pisava no piso lavado do adego respeitava a faixa seca e cada visita rendia prata

const PRECO_RODO := 7429
const GORJETA_RODO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_RODO)
	comprada = true

static func gorjeta_rodo() -> int:
	return GORJETA_RODO if comprada else 0
