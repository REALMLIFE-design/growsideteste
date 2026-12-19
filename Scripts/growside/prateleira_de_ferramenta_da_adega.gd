class_name PrateleiraDeFerramentaDaAdega
extends RefCounted

## Fatia 2360: prateleira de ferramenta arrumava o alicate e cada visita rendia prata

const PRECO_PRATFERRA := 5929
const GORJETA_PRATFERRA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PRATFERRA)
	comprada = true

static func gorjeta_pratferra() -> int:
	return GORJETA_PRATFERRA if comprada else 0
