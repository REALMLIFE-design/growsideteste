class_name EnfeiteDeNatalDoPonto
extends RefCounted

## Fatia 2327: enfeite de natal brilhava na vitrine e cada visita rendia prata

const PRECO_ENFNATAL := 5830
const GORJETA_ENFNATAL := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ENFNATAL)
	comprada = true

static func gorjeta_enfnatal() -> int:
	return GORJETA_ENFNATAL if comprada else 0
