class_name DoceDeAboboraDaAdega
extends RefCounted

## Fatia 1885: o doce de abóbora da adega fervia na panela de fundo largo da cozinha e o fregues que provava o doce de abóbora da adega levava o pote pra sobremesa do domingo e cada visita rendia prata

const PRECO_doceabobora := 4504
const GORJETA_doceabobora := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_doceabobora)
	comprada = true

static func gorjeta_doceabobora() -> int:
	return GORJETA_doceabobora if comprada else 0
