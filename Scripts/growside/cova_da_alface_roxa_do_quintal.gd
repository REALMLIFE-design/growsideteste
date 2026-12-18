class_name CovaDaAlfaceRoxaDoQuintal
extends RefCounted

## Fatia 3166: a cova da alface roxa do quintal abriu a roseta bordô na terra sombreada do canteiro e a visita que colheu a alface roxa da cova montou a salada colorida da janta e cada visita rendia prata

const PRECO_COVAALFACEROXA := 8347
const GORJETA_COVAALFACEROXA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COVAALFACEROXA)
	comprada = true

static func gorjeta_covaalfaceroxa() -> int:
	return GORJETA_COVAALFACEROXA if comprada else 0
