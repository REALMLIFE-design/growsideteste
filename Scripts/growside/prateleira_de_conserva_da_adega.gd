class_name PrateleiraDeConservaDaAdega
extends RefCounted

## Fatia 1560: a prateleira de conserva da adega exibia o picles e a azeitona da casa e o fregues que comprava o vidro de conserva voltava com a receita da tia e cada visita rendia prata

const PRECO_conserva := 3529
const GORJETA_conserva := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_conserva)
	comprada = true

static func gorjeta_conserva() -> int:
	return GORJETA_conserva if comprada else 0
