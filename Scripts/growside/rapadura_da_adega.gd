class_name RapaduraDaAdega
extends RefCounted

## Fatia 1780: a rapadura da adega adoçava o cafezinho do balcão e o fregues que provava a rapadura da adega elogiava a lembrança do interior e cada visita rendia prata

const PRECO_rapadura := 4189
const GORJETA_rapadura := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_rapadura)
	comprada = true

static func gorjeta_rapadura() -> int:
	return GORJETA_rapadura if comprada else 0
