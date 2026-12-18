class_name FolhetoDaLinhaDoPonto
extends RefCounted

## Fatia 2922: o folheto da linha do ponto dobrado no bolso do cobrador tinha o horario errado de sempre e a visita que leu o folheto da linha chegou cedo na feira e cada visita rendia prata

const PRECO_FOLHETOLINHA := 7615
const GORJETA_FOLHETOLINHA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FOLHETOLINHA)
	comprada = true

static func gorjeta_folhetolinha() -> int:
	return GORJETA_FOLHETOLINHA if comprada else 0
