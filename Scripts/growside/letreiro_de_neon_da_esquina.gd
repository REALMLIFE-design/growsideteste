class_name LetreiroDeNeonDaEsquina
extends RefCounted

## Fatia 2304: letreiro de neon que piscava a noite inteira e cada visita rendia prata

const PRECO_LETREIRO := 5761
const GORJETA_LETREIRO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_LETREIRO)
	comprada = true

static func gorjeta_letreiro() -> int:
	return GORJETA_LETREIRO if comprada else 0
