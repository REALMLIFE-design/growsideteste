class_name MoedaDouradaDaSorte
extends RefCounted

const PRECO_MOEDA_DOURADA := 1990
const GORJETA_MOEDA_DOURADA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_MOEDA_DOURADA)
	comprada = true

static func gorjeta_moeda_dourada() -> int:
	return GORJETA_MOEDA_DOURADA if comprada else 0
