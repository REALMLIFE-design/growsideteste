class_name PortaOvosDaAdega
extends RefCounted

## Fatia 1575: o porta-ovos da adega guardava a dúzia da fazenda da semana e o fregues que comprava a dúzia levava a vovó do ovo caipira e cada visita rendia prata

const PRECO_ovos := 3574
const GORJETA_ovos := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ovos)
	comprada = true

static func gorjeta_ovos() -> int:
	return GORJETA_ovos if comprada else 0
