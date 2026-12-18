class_name CadernetaDoFreguêsDoPonto
extends RefCounted

## Fatia 1487: a caderneta de capa dura do ponto anotava o fiado do mês e a visita que pedia pra anotar na caderneta já voltava no fim do mês pagar com juro de café e cada visita rendia prata

const PRECO_caderneta := 3310
const GORJETA_caderneta := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_caderneta)
	comprada = true

static func gorjeta_caderneta() -> int:
	return GORJETA_caderneta if comprada else 0
