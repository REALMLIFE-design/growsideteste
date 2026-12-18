class_name BanquinhoDoQuintal
extends RefCounted

## Fatia 1781: o banquinho do quintal descansava à sombra do cajueiro e a visita que sentava no banquinho do quintal não via a hora de voltar e cada visita rendia prata

const PRECO_banquinho := 4192
const GORJETA_banquinho := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_banquinho)
	comprada = true

static func gorjeta_banquinho() -> int:
	return GORJETA_banquinho if comprada else 0
