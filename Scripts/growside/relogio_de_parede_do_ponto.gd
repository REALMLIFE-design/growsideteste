class_name RelogioDeParedeDoPonto
extends RefCounted

## Fatia 1887: o relógio de parede do ponto atrasava cinco minutos todo mês na parede do caixa e a visita que conferia o relógio de parede do ponto chegava sempre no horário certo da régua e cada visita rendia prata

const PRECO_relogioparede := 4510
const GORJETA_relogioparede := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_relogioparede)
	comprada = true

static func gorjeta_relogioparede() -> int:
	return GORJETA_relogioparede if comprada else 0
