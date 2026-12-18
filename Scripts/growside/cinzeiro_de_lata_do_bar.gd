class_name CinzeiroDeLataDoBar
extends RefCounted

## Fatia 1948: o cinzeiro de lata do bar colecionava as pontas da rodada da noite no balcão do canto e o fregues que apagava no cinzeiro de lata do bar pedia a última antes de ir e cada visita rendia prata

const PRECO_cinzeirolata := 4693
const GORJETA_cinzeirolata := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_cinzeirolata)
	comprada = true

static func gorjeta_cinzeirolata() -> int:
	return GORJETA_cinzeirolata if comprada else 0
