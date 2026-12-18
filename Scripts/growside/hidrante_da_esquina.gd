class_name HidranteDaEsquina
extends RefCounted

## Fatia 1529: o hidrante vermelho da esquina velava o incêndio da vizinhança e a visita que brincava no hidrante no calor tomava o borrifo e agradecia e cada visita rendia prata

const PRECO_hidrante := 3436
const GORJETA_hidrante := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_hidrante)
	comprada = true

static func gorjeta_hidrante() -> int:
	return GORJETA_hidrante if comprada else 0
