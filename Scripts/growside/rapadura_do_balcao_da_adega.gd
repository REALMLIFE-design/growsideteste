class_name RapaduraDoBalcãoDaAdega
extends RefCounted

## Fatia 1400: a rapadura de latinha no balcão da adega adoçava o café do fregues da roça e o fregues que mordia a rapadura lembrava da infância no engenho e cada visita rendia prata

const PRECO_RAPADURA := 3049
const GORJETA_RAPADURA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_RAPADURA)
	comprada = true

static func gorjeta_rapadura() -> int:
	return GORJETA_RAPADURA if comprada else 0
