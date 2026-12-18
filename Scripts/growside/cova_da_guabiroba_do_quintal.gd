class_name CovaDaGuabirobaDoQuintal
extends RefCounted

## Fatia 3336: Cova da guabirobeira no quintal, frutinha amarela do mato que doce a boca de quem passa.

const PRECO_COVAGUABIROBA := 8857
const GORJETA_COVAGUABIROBA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COVAGUABIROBA)
	comprada = true

static func gorjeta_covaguabiroba() -> int:
	return GORJETA_COVAGUABIROBA if comprada else 0
