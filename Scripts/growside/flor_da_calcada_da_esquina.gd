class_name FlorDaCalçadaDaEsquina
extends RefCounted

## Fatia 1444: a flor que nasceu na fresta da calçada da esquina virou patrimônio da vila e a visita que passava regava a flor com a sobra do cantil e cada visita rendia prata

const PRECO_florcalada := 3181
const GORJETA_florcalada := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_florcalada)
	comprada = true

static func gorjeta_florcalada() -> int:
	return GORJETA_florcalada if comprada else 0
