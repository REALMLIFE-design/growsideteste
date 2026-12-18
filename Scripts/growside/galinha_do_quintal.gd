class_name GalinhaDoQuintal
extends RefCounted

## Fatia 1746: a galinha do quintal botava o ovo do café da manhã no cisco do fundo e a visita que recolhia da galinha do quintal levava o ovo morno da sorte e cada visita rendia prata

const PRECO_galinha := 4087
const GORJETA_galinha := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_galinha)
	comprada = true

static func gorjeta_galinha() -> int:
	return GORJETA_galinha if comprada else 0
