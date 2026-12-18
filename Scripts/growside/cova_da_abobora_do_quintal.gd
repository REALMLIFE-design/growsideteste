class_name CovaDaAboboraDoQuintal
extends RefCounted

## Fatia 2901: a cova da abobora do quintal corria pro muro e a visita que colheu a abobora da cova levou o doce de corte da vovo e cada visita rendia prata

const PRECO_COVAABOBORA := 7552
const GORJETA_COVAABOBORA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COVAABOBORA)
	comprada = true

static func gorjeta_covaabobora() -> int:
	return GORJETA_COVAABOBORA if comprada else 0
