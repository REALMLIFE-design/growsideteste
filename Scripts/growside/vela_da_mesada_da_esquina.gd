class_name VelaDaMesadaDaEsquina
extends RefCounted

## Fatia 1879: a vela da mesada da esquina queimava no bar da calçada quando escurecia cedo e a turma que rodeava a vela da mesada da esquina jogava cartas até a luz voltar e cada visita rendia prata

const PRECO_velamesada := 4486
const GORJETA_velamesada := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_velamesada)
	comprada = true

static func gorjeta_velamesada() -> int:
	return GORJETA_velamesada if comprada else 0
