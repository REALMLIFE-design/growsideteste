class_name HortelaDoQuintal
extends RefCounted

## Fatia 1871: a hortelã do quintal tomava o canteiro da cozinha com cheiro de chá e a visita que apanhava a hortelã do quintal levava o molho pra segundafeira e cada visita rendia prata

const PRECO_hortela := 4462
const GORJETA_hortela := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_hortela)
	comprada = true

static func gorjeta_hortela() -> int:
	return GORJETA_hortela if comprada else 0
