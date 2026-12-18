class_name MesaDeBarrisDaAdega
extends RefCounted

## Fatia 2235: mesa de barris improvisada no porao e cada visita rendia prata

const PRECO_MESABARRIS := 5554
const GORJETA_MESABARRIS := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_MESABARRIS)
	comprada = true

static func gorjeta_mesabarris() -> int:
	return GORJETA_MESABARRIS if comprada else 0
