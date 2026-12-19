class_name AnemometroDoAdega
extends RefCounted

## Fatia 3685: Anemometro da Adega, O anemometro da adega media a ventilacao do salao de degustacao..

const PRECO_VENTO := 9348
const GORJETA_VENTO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_VENTO)
	comprada = true

static func gorjeta_vento() -> int:
	return GORJETA_VENTO if comprada else 0
