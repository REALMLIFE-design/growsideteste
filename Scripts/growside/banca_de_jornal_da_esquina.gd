class_name BancaDeJornalDaEsquina
extends RefCounted

## Fatia 1329: a banca de jornal na quina da esquina vendia o dia e a fofoca da vila e a visita que comprava o jornal ficava mais meia hora conversando e cada visita rendia prata

const PRECO_BANCA := 2836
const GORJETA_BANCA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BANCA)
	comprada = true

static func gorjeta_banca() -> int:
	return GORJETA_BANCA if comprada else 0
