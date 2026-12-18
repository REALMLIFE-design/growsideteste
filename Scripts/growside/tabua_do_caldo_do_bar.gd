class_name TabuaDoCaldoDoBar
extends RefCounted

## Fatia 3083: a tabua do caldo do bar de ripa grossa servia de bandeja quente da cozinha ao balcao e a visita que carregou a tabua do caldo nao derramou a sopa de um cliente e cada visita rendia prata

const PRECO_TABUACALDO := 8098
const GORJETA_TABUACALDO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TABUACALDO)
	comprada = true

static func gorjeta_tabuacaldo() -> int:
	return GORJETA_TABUACALDO if comprada else 0
