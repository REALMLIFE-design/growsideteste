class_name CapachoDoPonto
extends RefCounted

## Fatia 1762: o capacho do ponto recebia o cliente com o bom dia bordado na porta e a visita que pisava o capacho do ponto saía com o dia mais leve e cada visita rendia prata

const PRECO_capacho := 4135
const GORJETA_capacho := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_capacho)
	comprada = true

static func gorjeta_capacho() -> int:
	return GORJETA_capacho if comprada else 0
