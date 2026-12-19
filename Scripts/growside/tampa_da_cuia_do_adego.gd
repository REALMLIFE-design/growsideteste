class_name TampaDaCuiaDoAdego
extends RefCounted

## Fatia 2894: a tampa da cuia do adego de pratinho de lata cobria a cuia do barril da poeira do fundo e a visita que erguia a tampa da cuia achava a agua fresca da manha e cada visita rendia prata

const PRECO_TAMPACUIA := 7531
const GORJETA_TAMPACUIA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TAMPACUIA)
	comprada = true

static func gorjeta_tampacuia() -> int:
	return GORJETA_TAMPACUIA if comprada else 0
