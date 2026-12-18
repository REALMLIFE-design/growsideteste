class_name CovaDaMelanciaDoQuintal
extends RefCounted

## Fatia 3281: melancia do quintal que esparrama no chão e rouba o sol do tomate

const PRECO_COVAMELANCIA := 8692
const GORJETA_COVAMELANCIA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COVAMELANCIA)
	comprada = true

static func gorjeta_covamelancia() -> int:
	return GORJETA_COVAMELANCIA if comprada else 0
