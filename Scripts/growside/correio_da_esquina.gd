class_name CorreioDaEsquina
extends RefCounted

## Fatia 1694: o correio da esquina guardava a carta do ausente na gaveta da banca e a visita que perguntava do correio da esquina levava o recado da família e cada visita rendia prata

const PRECO_correio := 3931
const GORJETA_correio := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_correio)
	comprada = true

static func gorjeta_correio() -> int:
	return GORJETA_correio if comprada else 0
