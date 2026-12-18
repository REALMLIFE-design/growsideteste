class_name CovaDoTaiobaDoQuintal
extends RefCounted

## Fatia 2946: a cova do taioba do quintal crescava na sombra da bananeira e a visita que colheu o taioba da cova levou o refogado com ovo da janta e cada visita rendia prata

const PRECO_COVATAIOBA := 7687
const GORJETA_COVATAIOBA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COVATAIOBA)
	comprada = true

static func gorjeta_covataioba() -> int:
	return GORJETA_COVATAIOBA if comprada else 0
