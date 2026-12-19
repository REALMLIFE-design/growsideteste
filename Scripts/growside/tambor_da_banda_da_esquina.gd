class_name TamborDaBandaDaEsquina
extends RefCounted

## Fatia 2659: o tambor da banda da esquina que sobrava dos ensaios e virava banco e brinquedo dos meninos

const PRECO_TAMBORBANDA := 6826
const GORJETA_TAMBORBANDA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TAMBORBANDA)
	comprada = true

static func gorjeta_tamborbanda() -> int:
	return GORJETA_TAMBORBANDA if comprada else 0
