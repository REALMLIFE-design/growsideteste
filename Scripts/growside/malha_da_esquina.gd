class_name MalhaDaEsquina
extends RefCounted

## Fatia 1829: a malha da esquina mediu a distância na terra batida do canteiro e a turma que jogava a malha da esquina apostava o refrigerante da tarde e cada visita rendia prata

const PRECO_malha := 4336
const GORJETA_malha := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_malha)
	comprada = true

static func gorjeta_malha() -> int:
	return GORJETA_malha if comprada else 0
