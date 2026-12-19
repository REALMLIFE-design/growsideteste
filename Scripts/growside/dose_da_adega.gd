class_name DoseDaAdega
extends RefCounted

## Fatia 1695: a dose da adega caía no copo grosso da casa e o fregues que brindava a dose da adega pagava a rodada do dia e cada visita rendia prata

const PRECO_dose := 3934
const GORJETA_dose := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_dose)
	comprada = true

static func gorjeta_dose() -> int:
	return GORJETA_dose if comprada else 0
