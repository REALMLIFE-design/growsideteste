class_name PortaBirutaDoBar
extends RefCounted

## Fatia 2778: o porta-biruta do bar guardava os birutas de papel do palito de dente e a visita que pedia a biruta depois do almoço ouvia o causo do dentista da vila e cada visita rendia prata

const PRECO_PORTABIRUTA := 7183
const GORJETA_PORTABIRUTA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PORTABIRUTA)
	comprada = true

static func gorjeta_portabiruta() -> int:
	return GORJETA_PORTABIRUTA if comprada else 0
