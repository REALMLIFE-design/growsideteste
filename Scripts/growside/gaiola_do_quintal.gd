class_name GaiolaDoQuintal
extends RefCounted

## Fatia 1741: a gaiola do quintal abrigava o canário que acordava a rua e a visita que ouvia a gaiola do quintal cantar levava o dia mais leve e cada visita rendia prata

const PRECO_gaiola := 4072
const GORJETA_gaiola := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_gaiola)
	comprada = true

static func gorjeta_gaiola() -> int:
	return GORJETA_gaiola if comprada else 0
