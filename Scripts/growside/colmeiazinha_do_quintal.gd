class_name ColmeiazinhaDoQuintal
extends RefCounted

## Fatia 2771: a colmeiazinha do quintal morava no oco do tronco do jambeiro e a visita que esperava o mel do ano levava a colherzinha do primeiro mel e cada visita rendia prata

const PRECO_COLMEIAZINHA := 7162
const GORJETA_COLMEIAZINHA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COLMEIAZINHA)
	comprada = true

static func gorjeta_colmeiazinha() -> int:
	return GORJETA_COLMEIAZINHA if comprada else 0
