class_name PocheteDoCobradorDoPonto
extends RefCounted

## Fatia 3097: a pochete do cobrador do ponto de fivela dupla guardava o troco da volta no peito e a visita que pagou certinho na pochete do cobrador recebeu o troco na hora e cada visita rendia prata

const PRECO_POCHETECOBRADOR := 8140
const GORJETA_POCHETECOBRADOR := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_POCHETECOBRADOR)
	comprada = true

static func gorjeta_pochetecobrador() -> int:
	return GORJETA_POCHETECOBRADOR if comprada else 0
