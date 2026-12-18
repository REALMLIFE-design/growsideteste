class_name CanteiroDeGirassolDoQuintal
extends RefCounted

## Fatia 1501: o canteiro de girassol no quintal virava pro lado do sol e a visita que olhava o girassol na hora do almoço saía com a foto do girassol no celular e cada visita rendia prata

const PRECO_canteirogiras := 3352
const GORJETA_canteirogiras := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_canteirogiras)
	comprada = true

static func gorjeta_canteirogiras() -> int:
	return GORJETA_canteirogiras if comprada else 0
