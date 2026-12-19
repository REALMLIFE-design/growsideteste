class_name RoloDeFitaDoAdega
extends RefCounted

## Fatia 3655: Rolo de Fita da Adega, O rolo de fita da adega lacrava as caixas de garrafas da entrega..

const PRECO_FITA := 9318
const GORJETA_FITA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FITA)
	comprada = true

static func gorjeta_fita() -> int:
	return GORJETA_FITA if comprada else 0
