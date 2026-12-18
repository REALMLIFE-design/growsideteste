class_name PrateleiraDeConservasDaAdega
extends RefCounted

## Fatia 1370: a prateleira de conservas no fundo da adega alinhava os potes de pimenta da safra e o fregues que provava a pimenta levava um pote e uma história e cada visita rendia prata

const PRECO_CONSERVAS := 2959
const GORJETA_CONSERVAS := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CONSERVAS)
	comprada = true

static func gorjeta_conservas() -> int:
	return GORJETA_CONSERVAS if comprada else 0
