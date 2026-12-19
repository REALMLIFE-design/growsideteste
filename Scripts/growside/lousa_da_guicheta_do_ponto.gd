class_name LousaDaGuichetaDoPonto
extends RefCounted

## Fatia 3092: a lousa da guicheta do ponto pendurada no gancho anunciava a tarifa do turno com giz fresco e a visita que leu a lousa da guicheta pagou a passagem sem errar um centavo e cada visita rendia prata

const PRECO_LOUSAGUICHETA := 8125
const GORJETA_LOUSAGUICHETA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_LOUSAGUICHETA)
	comprada = true

static func gorjeta_lousaguicheta() -> int:
	return GORJETA_LOUSAGUICHETA if comprada else 0
