class_name CovaDaSerralhaDoQuintal
extends RefCounted

## Fatia 3106: a cova da serralha do quintal correu a rama rasteira pelo chão do fundo do quintal e a visita que colheu a serralha da cova levou o refogado caseiro da janta e cada visita rendia prata

const PRECO_COVASERRALHA := 8167
const GORJETA_COVASERRALHA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COVASERRALHA)
	comprada = true

static func gorjeta_covaserralha() -> int:
	return GORJETA_COVASERRALHA if comprada else 0
