class_name CordaoDaVarandaDoAdego
extends RefCounted

## Fatia 2755: o cordao da varanda do adego estendia a roupa lavada da manha e a visita que sentava na varanda com o cafezinho levava o cheiro da roupa de sol e cada visita rendia prata

const PRECO_CORDAO := 7114
const GORJETA_CORDAO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CORDAO)
	comprada = true

static func gorjeta_cordao() -> int:
	return GORJETA_CORDAO if comprada else 0
