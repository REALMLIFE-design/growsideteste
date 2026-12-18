class_name CanteiroDeHortelãDaEsquina
extends RefCounted

## Fatia 1489: o canteiro de hortelã na esquina espalhava o cheiro pela calçada e a visita que apanhava o raminho de hortelã levava o tempero do chá da noite e cada visita rendia prata

const PRECO_canteirohortela := 3316
const GORJETA_canteirohortela := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_canteirohortela)
	comprada = true

static func gorjeta_canteirohortela() -> int:
	return GORJETA_canteirohortela if comprada else 0
