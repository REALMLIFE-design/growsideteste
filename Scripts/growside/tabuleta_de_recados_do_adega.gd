class_name TabuletaDeRecadosDoAdega
extends RefCounted

## Fatia 3522: Tabuleta de recados, a tabuleta de recados na adega anotava recado em recado e guardava a conversa.

const PRECO_RECADOS := 9185
const GORJETA_RECADOS := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_RECADOS)
	comprada = true

static func gorjeta_recados() -> int:
	return GORJETA_RECADOS if comprada else 0
