class_name ComedouroDePassaroDoQuintal
extends RefCounted

## Fatia 2606: comedouro de lata pendurado pro passarinho do quintal

const PRECO_COMEDOURO := 6667
const GORJETA_COMEDOURO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COMEDOURO)
	comprada = true

static func gorjeta_comedouro() -> int:
	return GORJETA_COMEDOURO if comprada else 0
