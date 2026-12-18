class_name PlaquinhaDaLinhaDoPonto
extends RefCounted

## Fatia 2857: a plaquinha da linha do ponto virava a cada troca de horario com o giz da cobradora e a visita que lia a plaquinha da linha economizava a espera da fila e cada visita rendia prata

const PRECO_PLAQUINHALINHA := 7420
const GORJETA_PLAQUINHALINHA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PLAQUINHALINHA)
	comprada = true

static func gorjeta_plaquinhalinha() -> int:
	return GORJETA_PLAQUINHALINHA if comprada else 0
