class_name CovaDaMandiocaRoxaDoQuintal
extends RefCounted

## Fatia 3161: a cova da mandioca roxa do quintal levantou a touceira de folha escura no fundo da terra do morro e a visita que arrancou a mandioca roxa da cova fez o pirão da janta da cor da noite e cada visita rendia prata

const PRECO_COVAMANDIOCAROXA := 8332
const GORJETA_COVAMANDIOCAROXA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COVAMANDIOCAROXA)
	comprada = true

static func gorjeta_covamandiocaroxa() -> int:
	return GORJETA_COVAMANDIOCAROXA if comprada else 0
