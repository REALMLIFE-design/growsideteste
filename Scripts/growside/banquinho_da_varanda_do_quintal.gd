class_name BanquinhoDaVarandaDoQuintal
extends RefCounted

## Fatia 1731: o banquinho da varanda do quintal esperava o cafezinho das cinco e a visita que sentava no banquinho da varanda do quintal ficava até a serenata e cada visita rendia prata

const PRECO_banquinhovaranda := 4042
const GORJETA_banquinhovaranda := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_banquinhovaranda)
	comprada = true

static func gorjeta_banquinhovaranda() -> int:
	return GORJETA_banquinhovaranda if comprada else 0
