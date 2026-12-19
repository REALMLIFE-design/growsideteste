class_name CompartimentoDeGarrafasDoAdega
extends RefCounted

## Fatia 3741: Compartimento de Garrafas da Adega, O compartimento de garrafas da adega organizava a colecao por tipo..

const PRECO_GARRAFAS := 9404
const GORJETA_GARRAFAS := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_GARRAFAS)
	comprada = true

static func gorjeta_garrafas() -> int:
	return GORJETA_GARRAFAS if comprada else 0
