class_name TapetinhoDoBancoDoPonto
extends RefCounted

## Fatia 3117: o tapetinho do banco do ponto de saco de farinha forrou o banco quebrado da espera e a visita que sentou no tapetinho do banco nao sujou a roupa do trabalho e cada visita rendia prata

const PRECO_TAPETINHOBANCO := 8200
const GORJETA_TAPETINHOBANCO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TAPETINHOBANCO)
	comprada = true

static func gorjeta_tapetinhobanco() -> int:
	return GORJETA_TAPETINHOBANCO if comprada else 0
