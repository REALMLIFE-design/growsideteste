class_name BicicletaDoEntregadorDoPonto
extends RefCounted

## Fatia 1907: a bicicleta do entregador do ponto esperava encostada no toldo com a cestinha cheia de encomendas e a visita que via a bicicleta do entregador do ponto já sabia que a rua rendia corrida e cada visita rendia prata

const PRECO_bicicletaentregador := 4570
const GORJETA_bicicletaentregador := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_bicicletaentregador)
	comprada = true

static func gorjeta_bicicletaentregador() -> int:
	return GORJETA_bicicletaentregador if comprada else 0
