class_name GuaritaDaEsquina
extends RefCounted

## Fatia 1659: a guarita da esquina abrigava o vigia da madrugada da rua e a visita que cumprimentava o vigia da guarita dormia sossegado e cada visita rendia prata

const PRECO_guarita := 3826
const GORJETA_guarita := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_guarita)
	comprada = true

static func gorjeta_guarita() -> int:
	return GORJETA_guarita if comprada else 0
