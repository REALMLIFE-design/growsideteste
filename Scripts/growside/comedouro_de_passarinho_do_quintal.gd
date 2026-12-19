class_name ComedouroDePassarinhoDoQuintal
extends RefCounted

## Fatia 2136: o comedouro de passarinho do quintal recebia o bicho do muro no galho de sempre e cada visita rendia prata

const PRECO_COMEPASSA := 5257
const GORJETA_COMEPASSA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COMEPASSA)
	comprada = true

static func gorjeta_comepassa() -> int:
	return GORJETA_COMEPASSA if comprada else 0
