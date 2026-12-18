class_name BancaDeFlorDaEsquina
extends RefCounted

## Fatia 2149: a banca de flor da esquina vendia o buquê da tarde no vaso de sempre e cada visita rendia prata

const PRECO_BANCAFLOR := 5296
const GORJETA_BANCAFLOR := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BANCAFLOR)
	comprada = true

static func gorjeta_bancaflor() -> int:
	return GORJETA_BANCAFLOR if comprada else 0
