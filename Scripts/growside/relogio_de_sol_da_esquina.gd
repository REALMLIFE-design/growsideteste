class_name RelogioDeSolDaEsquina
extends RefCounted

## Fatia 1339: o relógio de sol na mureta da esquina marcava a hora da rodada pela sombra e a visita que chegava na hora marcada jantava com a sombra ainda no nove e cada visita rendia prata

const PRECO_RELOGIO := 2866
const GORJETA_RELOGIO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_RELOGIO)
	comprada = true

static func gorjeta_relogio() -> int:
	return GORJETA_RELOGIO if comprada else 0
