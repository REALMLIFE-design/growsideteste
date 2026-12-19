class_name JasmimDoQuintal
extends RefCounted

## Fatia 1841: o jasmim do quintal perfumava a noite na trepadeira da parede e a visita que passava perto do jasmim do quintal ficava mais tempo na porta e cada visita rendia prata

const PRECO_jasmim := 4372
const GORJETA_jasmim := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_jasmim)
	comprada = true

static func gorjeta_jasmim() -> int:
	return GORJETA_jasmim if comprada else 0
