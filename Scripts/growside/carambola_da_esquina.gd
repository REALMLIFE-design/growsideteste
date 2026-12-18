class_name CarambolaDaEsquina
extends RefCounted

## Fatia 2299: carambola da esquina que ecoava a tacada e cada visita rendia prata

const PRECO_CARAMBOLA := 5746
const GORJETA_CARAMBOLA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CARAMBOLA)
	comprada = true

static func gorjeta_carambola() -> int:
	return GORJETA_CARAMBOLA if comprada else 0
