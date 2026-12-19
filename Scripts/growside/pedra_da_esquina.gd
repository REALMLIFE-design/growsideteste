class_name PedraDaEsquina
extends RefCounted

## Fatia 1744: a pedra da esquina servia de banco pra turma da tarde e a visita que sentava na pedra da esquina ficava sabendo da rua inteira e cada visita rendia prata

const PRECO_pedra := 4081
const GORJETA_pedra := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_pedra)
	comprada = true

static func gorjeta_pedra() -> int:
	return GORJETA_pedra if comprada else 0
