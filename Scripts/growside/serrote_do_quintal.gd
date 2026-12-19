class_name SerroteDoQuintal
extends RefCounted

## Fatia 2656: o serrote do quintal que cortou cadeira, caixote e ate o cabide do corredor, ferramenta de geração

const PRECO_SERROTE := 6817
const GORJETA_SERROTE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_SERROTE)
	comprada = true

static func gorjeta_serrote() -> int:
	return GORJETA_SERROTE if comprada else 0
