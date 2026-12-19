class_name TabuaDaFrutaDaEsquina
extends RefCounted

## Fatia 2979: a tabua da fruta da esquina de madeira clara cortava a melancia da banca em fatias de prova e a visita que provou na tabua da fruta levou o pedaço inteiro de brinde e cada visita rendia prata

const PRECO_TABUAFRUTA := 7786
const GORJETA_TABUAFRUTA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TABUAFRUTA)
	comprada = true

static func gorjeta_tabuafruta() -> int:
	return GORJETA_TABUAFRUTA if comprada else 0
