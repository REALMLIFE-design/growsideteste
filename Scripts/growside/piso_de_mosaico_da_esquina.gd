class_name PisoDeMosaicoDaEsquina
extends RefCounted

## Fatia 2104: o piso de mosaico da esquina desenhou o caminho da porta com o azulejo trincado de sempre e a visita que pisou no piso de mosaico da esquina e cada visita rendia prata

const PRECO_PISOMOSAICO := 5161
const GORJETA_PISOMOSAICO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PISOMOSAICO)
	comprada = true

static func gorjeta_pisomosaico() -> int:
	return GORJETA_PISOMOSAICO if comprada else 0
