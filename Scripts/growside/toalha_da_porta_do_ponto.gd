class_name ToalhaDaPortaDoPonto
extends RefCounted

## Fatia 2202: a toalha da porta do ponto dava as boas-vindas na entrada e cada visita rendia prata

const PRECO_TOALHAPORTA := 5455
const GORJETA_TOALHAPORTA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TOALHAPORTA)
	comprada = true

static func gorjeta_toalhaporta() -> int:
	return GORJETA_TOALHAPORTA if comprada else 0
