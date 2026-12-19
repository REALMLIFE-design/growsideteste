class_name AbajurDaAdega
extends RefCounted

## Fatia 1285: o abajur de pano nas mesas da adega deixava a luz amarela e o papo longo e a visita perdia a hora sem perceber e cada visita rendia prata

const PRECO_ABAJUR := 2704
const GORJETA_ABAJUR := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ABAJUR)
	comprada = true

static func gorjeta_abajur() -> int:
	return GORJETA_ABAJUR if comprada else 0
