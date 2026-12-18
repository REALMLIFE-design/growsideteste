class_name GavetaDaGuichetaDoPonto
extends RefCounted

## Fatia 2852: a gaveta da guicheta do ponto fechava no tranco do fim do dia e a visita que ouvia a gaveta da guicheta trancar sabia que o ultimo onibus passava e cada visita rendia prata

const PRECO_GAVETAGUICHETA := 7405
const GORJETA_GAVETAGUICHETA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_GAVETAGUICHETA)
	comprada = true

static func gorjeta_gavetaguicheta() -> int:
	return GORJETA_GAVETAGUICHETA if comprada else 0
