class_name CovaDaPimentaVerdeDoQuintal
extends RefCounted

## Fatia 3286: pimenta verde do quintal que pica mais que a roxa

const PRECO_COVAPIMENTAVERDE := 8707
const GORJETA_COVAPIMENTAVERDE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COVAPIMENTAVERDE)
	comprada = true

static func gorjeta_covapimentaverde() -> int:
	return GORJETA_COVAPIMENTAVERDE if comprada else 0
