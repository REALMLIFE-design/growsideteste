class_name GavetaDoMovelDoPonto
extends RefCounted

## Fatia 1882: a gaveta do móvel do ponto guardava as fichas do freguês antigo no fundo do balcão e a visita que ouvia a gaveta do móvel do ponto já sabia que era dia de fiado e cada visita rendia prata

const PRECO_gavetamovel := 4495
const GORJETA_gavetamovel := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_gavetamovel)
	comprada = true

static func gorjeta_gavetamovel() -> int:
	return GORJETA_gavetamovel if comprada else 0
