class_name CanteiroDeFloresDoQuintal
extends RefCounted

## Fatia 1396: o canteiro de flores na entrada do quintal coloria a chegada da visita e quem chegava na flor da manhã entrava com a alma lavada e cada visita rendia prata

const PRECO_CANTEIROFLOR := 3037
const GORJETA_CANTEIROFLOR := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CANTEIROFLOR)
	comprada = true

static func gorjeta_canteiroflor() -> int:
	return GORJETA_CANTEIROFLOR if comprada else 0
