class_name TampaDoTonelDaAdega
extends RefCounted

## Fatia 2185: a tampa do tonel da adega guardava o aroma da casa e cada visita rendia prata

const PRECO_TAMPATONEL := 5404
const GORJETA_TAMPATONEL := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TAMPATONEL)
	comprada = true

static func gorjeta_tampatonel() -> int:
	return GORJETA_TAMPATONEL if comprada else 0
