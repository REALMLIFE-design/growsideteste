class_name CadeiraDaMarcaDoPonto
extends RefCounted

## Fatia 2947: a cadeira da marca do ponto de palha remendada era a cadeira de quem chegou primeiro e a visita que marcou a cadeira da marca garantiu o lugar da van inteira e cada visita rendia prata

const PRECO_CADEIRAMARCA := 7690
const GORJETA_CADEIRAMARCA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CADEIRAMARCA)
	comprada = true

static func gorjeta_cadeiramarca() -> int:
	return GORJETA_CADEIRAMARCA if comprada else 0
