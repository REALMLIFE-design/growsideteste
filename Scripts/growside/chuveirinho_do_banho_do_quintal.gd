class_name ChuveirinhoDoBanhoDoQuintal
extends RefCounted

## Fatia 1926: o chuveirinho do banho do quintal esquentava no sol da garrafa preta e a molecada que tomava o banho do chuveirinho do banho do quintal gritava no primeiro jato frio e cada visita rendia prata

const PRECO_chuveirinhobanho := 4627
const GORJETA_chuveirinhobanho := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_chuveirinhobanho)
	comprada = true

static func gorjeta_chuveirinhobanho() -> int:
	return GORJETA_chuveirinhobanho if comprada else 0
