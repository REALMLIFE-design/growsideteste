class_name BanquinhoDePipaDoQuintal
extends RefCounted

## Fatia 2111: o banquinho de pipa do quintal serviu de mesa da brincadeira com o assento remendado de sempre e a visita que sentou no banquinho de pipa do quintal e cada visita rendia prata

const PRECO_BANQUPIPA := 5182
const GORJETA_BANQUPIPA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BANQUPIPA)
	comprada = true

static func gorjeta_banqupipa() -> int:
	return GORJETA_BANQUPIPA if comprada else 0
