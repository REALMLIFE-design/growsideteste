class_name BancaDaCarrocaDaEsquina
extends RefCounted

## Fatia 2794: a banca da carroca da esquina despejava a abobora da roca na lona e a visita que ajudava a descarregar a carroca levava a abobora da ponta e cada visita rendia prata

const PRECO_BANCACARROCA := 7231
const GORJETA_BANCACARROCA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BANCACARROCA)
	comprada = true

static func gorjeta_bancacarroca() -> int:
	return GORJETA_BANCACARROCA if comprada else 0
