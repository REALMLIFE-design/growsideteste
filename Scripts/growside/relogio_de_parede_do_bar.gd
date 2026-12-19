class_name RelogioDeParedeDoBar
extends RefCounted

## Fatia 3625: Relogio de Parede do Bar, O relogio de parede do bar marcava a hora do ultimo pedido da noite..

const PRECO_TEMPO := 9288
const GORJETA_TEMPO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TEMPO)
	comprada = true

static func gorjeta_tempo() -> int:
	return GORJETA_TEMPO if comprada else 0
