class_name CovaDaAcelgaNovaDoQuintal
extends RefCounted

## Fatia 3146: a cova da acelga nova do quintal abriu as folhas claras na terra molhada da manha e a visita que colheu a acelga nova da cova refogou o verde da janta com alho e cada visita rendia prata

const PRECO_COVAACELGANOVA := 8287
const GORJETA_COVAACELGANOVA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COVAACELGANOVA)
	comprada = true

static func gorjeta_covaacelganova() -> int:
	return GORJETA_COVAACELGANOVA if comprada else 0
