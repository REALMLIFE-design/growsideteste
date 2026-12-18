class_name ArvoreDaQuinaDaEsquina
extends RefCounted

## Fatia 2579: A arvore da quina da esquina, de sombra declarada, que marca ponto de encontro e ve toda mudanca passar.

const PRECO_arvquina := 6586
const GORJETA_arvquina := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_arvquina)
	comprada = true

static func gorjeta_arvquina() -> int:
	return GORJETA_arvquina if comprada else 0
