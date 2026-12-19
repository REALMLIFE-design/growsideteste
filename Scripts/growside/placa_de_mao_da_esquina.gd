class_name PlacaDeMaoDaEsquina
extends RefCounted

## Fatia 2549: A placa de mao da esquina, escrita com tinta de pincel, apontando atalho que so quem mora ali conhece.

const PRECO_placamao := 6496
const GORJETA_placamao := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_placamao)
	comprada = true

static func gorjeta_placamao() -> int:
	return GORJETA_placamao if comprada else 0
