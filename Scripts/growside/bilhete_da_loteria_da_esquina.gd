class_name BilheteDaLoteriaDaEsquina
extends RefCounted

## Fatia 1524: o bilhete da loteria da esquina prometia o prêmio da semana e a visita que fazia o jogo voltava pra conferir o bilhete e cada visita rendia prata

const PRECO_bilhete := 3421
const GORJETA_bilhete := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_bilhete)
	comprada = true

static func gorjeta_bilhete() -> int:
	return GORJETA_bilhete if comprada else 0
