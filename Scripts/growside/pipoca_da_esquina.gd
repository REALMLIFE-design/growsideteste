class_name PipocaDaEsquina
extends RefCounted

## Fatia 1764: a pipoca da esquina estourava no carrinho da praça e a criança que comprava a pipoca da esquina ficava vendo o jogo até escurecer e cada visita rendia prata

const PRECO_pipoca := 4141
const GORJETA_pipoca := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_pipoca)
	comprada = true

static func gorjeta_pipoca() -> int:
	return GORJETA_pipoca if comprada else 0
