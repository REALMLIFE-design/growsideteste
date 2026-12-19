class_name FogareiroDoQuintal
extends RefCounted

## Fatia 1366: o fogareiro de barro no canto do quintal acendia o fogo do almoço de domingo e a visita que chegava cedo cedo ficava com o café na mão esquentando as mãos e cada visita rendia prata

const PRECO_FOGAREIRO := 2947
const GORJETA_FOGAREIRO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FOGAREIRO)
	comprada = true

static func gorjeta_fogareiro() -> int:
	return GORJETA_FOGAREIRO if comprada else 0
