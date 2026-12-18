class_name TabuaDeCorteDoBar
extends RefCounted

## Fatia 2588: tabela marcada de tira-gosto na cozinha do bar

const PRECO_TABUACORTE := 6613
const GORJETA_TABUACORTE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TABUACORTE)
	comprada = true

static func gorjeta_tabuacorte() -> int:
	return GORJETA_TABUACORTE if comprada else 0
