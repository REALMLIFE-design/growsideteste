class_name CovaDaAcelgaDoQuintal
extends RefCounted

## Fatia 3041: a cova da acelga do quintal abriu as folhas grandes ao pé do jambeiro e a visita que colheu a acelga da cova levou o embrulho verdão da janta e cada visita rendia prata

const PRECO_COVAACELGA := 7972
const GORJETA_COVAACELGA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COVAACELGA)
	comprada = true

static func gorjeta_covaacelga() -> int:
	return GORJETA_COVAACELGA if comprada else 0
