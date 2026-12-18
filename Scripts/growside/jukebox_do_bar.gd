class_name JukeboxDoBar
extends RefCounted

## Fatia 1263: a jukebox no fundo do bar tocava a escolha da visita por uma moeda e a roda de música no meio da noite puxava dança e cada visita rendia prata e cada visita rendia prata

const PRECO_JUKE := 2638
const GORJETA_JUKE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_JUKE)
	comprada = true

static func gorjeta_juke() -> int:
	return GORJETA_JUKE if comprada else 0
