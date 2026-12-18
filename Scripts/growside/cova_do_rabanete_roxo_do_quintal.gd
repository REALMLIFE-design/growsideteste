class_name CovaDoRabaneteRoxoDoQuintal
extends RefCounted

## Fatia 3151: a cova do rabanete roxo do quintal pintou o canteiro de roxo escuro na terra fofa da semana e a visita que puxou o rabanete roxo da cova crocante na salada inteira e cada visita rendia prata

const PRECO_COVARABANETEROXO := 8302
const GORJETA_COVARABANETEROXO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COVARABANETEROXO)
	comprada = true

static func gorjeta_covarabaneteroxo() -> int:
	return GORJETA_COVARABANETEROXO if comprada else 0
