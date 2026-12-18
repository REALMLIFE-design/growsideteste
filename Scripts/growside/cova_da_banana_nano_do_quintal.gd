class_name CovaDaBananaNanoDoQuintal
extends RefCounted

## Fatia 3276: banana nanica que dobra a bananeira na semana da safra

const PRECO_COVABANANANANO := 8677
const GORJETA_COVABANANANANO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COVABANANANANO)
	comprada = true

static func gorjeta_covabananano() -> int:
	return GORJETA_COVABANANANANO if comprada else 0
