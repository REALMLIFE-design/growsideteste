class_name FioDaEsquina
extends RefCounted

## Fatia 1689: o fio da esquina estendia a roupa lavada entre os postes e a visita que passava sob o fio da esquina sentia o cheiro de roupa limpa da rua e cada visita rendia prata

const PRECO_fio := 3916
const GORJETA_fio := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_fio)
	comprada = true

static func gorjeta_fio() -> int:
	return GORJETA_fio if comprada else 0
