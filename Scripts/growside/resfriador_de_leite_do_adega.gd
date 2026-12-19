class_name ResfriadorDeLeiteDoAdega
extends RefCounted

## Fatia 3931: Resfriador de Leite da Adega, O resfriador de leite da adega mantinha os produtos frescos..

const PRECO_LEITE_3931 := 9594
const GORJETA_LEITE_3931 := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_LEITE_3931)
	comprada = true

static func gorjeta_leite_3931() -> int:
	return GORJETA_LEITE_3931 if comprada else 0
