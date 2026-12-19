class_name TamboreteDaMarcaDoPonto
extends RefCounted

## Fatia 2957: o tamborete da marca do ponto de couro curtido ficava no canto da espera e a visita que sentou no tamborete da marca virou figura da linha e cada visita rendia prata

const PRECO_TAMBORETEMARCA := 7720
const GORJETA_TAMBORETEMARCA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TAMBORETEMARCA)
	comprada = true

static func gorjeta_tamboretemarca() -> int:
	return GORJETA_TAMBORETEMARCA if comprada else 0
