class_name EstatuaDoTrovadorDoPonto
extends RefCounted

## Fatia 2057: a estatua do trovador do ponto vigiou a calçada da porta com o gesso rachado de sempre e a visita que tirou foto com a estatua do trovador do ponto e cada visita rendia prata

const PRECO_ESTATUATROVADOR := 5020
const GORJETA_ESTATUATROVADOR := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ESTATUATROVADOR)
	comprada = true

static func gorjeta_estatuatrovador() -> int:
	return GORJETA_ESTATUATROVADOR if comprada else 0
