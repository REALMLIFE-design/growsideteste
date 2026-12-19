class_name BanquinhoDoJambeiroDoQuintal
extends RefCounted

## Fatia 2796: o banquinho do jambeiro do quintal morava debaixo da sombra da arvore e a visita que sentava no banquinho do jambeiro colhia a fruta do galho baixo e cada visita rendia prata

const PRECO_BANQUINHOJAMBEIRO := 7237
const GORJETA_BANQUINHOJAMBEIRO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BANQUINHOJAMBEIRO)
	comprada = true

static func gorjeta_banquinhojambeiro() -> int:
	return GORJETA_BANQUINHOJAMBEIRO if comprada else 0
