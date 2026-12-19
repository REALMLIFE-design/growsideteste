class_name LequeDePalhaDaEsquina
extends RefCounted

## Fatia 3610: Leque de Palha da Esquina, O leque de palha da esquina refrescava a visita no calor do meio dia..

const PRECO_LEQUE := 9273
const GORJETA_LEQUE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_LEQUE)
	comprada = true

static func gorjeta_leque() -> int:
	return GORJETA_LEQUE if comprada else 0
