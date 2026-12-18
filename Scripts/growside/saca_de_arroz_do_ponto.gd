class_name SacaDeArrozDoPonto
extends RefCounted

## Fatia 1622: a saca de arroz do ponto esperava a semana de vendas empilhada no depósito e a visita que levava a saca inteira ganhava o desconto do mês e cada visita rendia prata

const PRECO_arroz := 3715
const GORJETA_arroz := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_arroz)
	comprada = true

static func gorjeta_arroz() -> int:
	return GORJETA_arroz if comprada else 0
