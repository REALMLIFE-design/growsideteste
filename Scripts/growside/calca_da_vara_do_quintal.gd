class_name CalcaDaVaraDoQuintal
extends RefCounted

## Fatia 1356: a calça de pano da vara pendurada no gancho do quintal esperava a pescaria do domingo e a visita que pedia emprestado voltava com o peixe do almoço e cada visita rendia prata

const PRECO_CALCAVARA := 2917
const GORJETA_CALCAVARA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CALCAVARA)
	comprada = true

static func gorjeta_calcavara() -> int:
	return GORJETA_CALCAVARA if comprada else 0
