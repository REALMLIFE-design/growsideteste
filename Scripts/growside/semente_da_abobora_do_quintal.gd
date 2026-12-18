class_name SementeDaAboboraDoQuintal
extends RefCounted

## Fatia 2811: a semente da abobora do quintal secava na janela do sol da tarde e a visita que levava a semente da abobora voltava com a noticia da muda brotada e cada visita rendia prata

const PRECO_SEMENTE := 7282
const GORJETA_SEMENTE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_SEMENTE)
	comprada = true

static func gorjeta_semente() -> int:
	return GORJETA_SEMENTE if comprada else 0
