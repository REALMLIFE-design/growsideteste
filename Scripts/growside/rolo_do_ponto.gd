class_name RoloDoPonto
extends RefCounted

## Fatia 1682: o rolo do ponto imprimia a nota da compra atrás do balcão e a visita que esperava o rolo do ponto conferia o pedido na hora e cada visita rendia prata

const PRECO_rolo := 3895
const GORJETA_rolo := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_rolo)
	comprada = true

static func gorjeta_rolo() -> int:
	return GORJETA_rolo if comprada else 0
