class_name CanteirinhoDoQuintal
extends RefCounted

## Fatia 2736: o canteirinho do quintal florescia o boldo do chá da tarde e a visita que colhia a folha do canteirinho levava o chá passado na hora e cada visita rendia prata

const PRECO_CANTEIRINHO := 7057
const GORJETA_CANTEIRINHO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CANTEIRINHO)
	comprada = true

static func gorjeta_canteirinho() -> int:
	return GORJETA_CANTEIRINHO if comprada else 0
