class_name LencolDoAssentoDoPonto
extends RefCounted

## Fatia 2972: o lencol do assento do ponto lavado no domingo cobria o banco quente do sol e a visita que sentou no lencol do assento não queimou a coxa na van e cada visita rendia prata

const PRECO_LENCOLASSENTO := 7765
const GORJETA_LENCOLASSENTO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_LENCOLASSENTO)
	comprada = true

static func gorjeta_lencolassento() -> int:
	return GORJETA_LENCOLASSENTO if comprada else 0
