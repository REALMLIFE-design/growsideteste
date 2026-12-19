class_name TabuletaDeRecadosDoPonto
extends RefCounted

## Fatia 3482: Tabuleta de recados, a tabuleta de recados no ponto anotava recado em recado e trazia vizinho de volta.

const PRECO_RECADOS := 9145
const GORJETA_RECADOS := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_RECADOS)
	comprada = true

static func gorjeta_recados() -> int:
	return GORJETA_RECADOS if comprada else 0
