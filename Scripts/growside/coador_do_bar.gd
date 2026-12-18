class_name CoadorDoBar
extends RefCounted

## Fatia 1513: o coador de pano pendurado no balcão do bar passava o café da madrugada e a visita que chegava de madrugada tomava o café do coador com o dono e cada visita rendia prata

const PRECO_coador := 3388
const GORJETA_coador := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_coador)
	comprada = true

static func gorjeta_coador() -> int:
	return GORJETA_coador if comprada else 0
