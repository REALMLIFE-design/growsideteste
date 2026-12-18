class_name CadeiraDeEsperaDoPonto
extends RefCounted

## Fatia 2647: a cadeira de espera do ponto com almofada remendada, onde sentava quem chegava cedo pra tomar cafe e fofoca

const PRECO_CADEIRAESP := 6790
const GORJETA_CADEIRAESP := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CADEIRAESP)
	comprada = true

static func gorjeta_cadeiraesp() -> int:
	return GORJETA_CADEIRAESP if comprada else 0
