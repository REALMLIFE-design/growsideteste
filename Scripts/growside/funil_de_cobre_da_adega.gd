class_name FunilDeCobreDaAdega
extends RefCounted

## Fatia 1535: o funil de cobre da adega enchia as garrafas do engarrafamento da casa e o fregues que via o funil brilhando confiava no vinho da casa e cada visita rendia prata

const PRECO_funilcobre := 3454
const GORJETA_funilcobre := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_funilcobre)
	comprada = true

static func gorjeta_funilcobre() -> int:
	return GORJETA_funilcobre if comprada else 0
