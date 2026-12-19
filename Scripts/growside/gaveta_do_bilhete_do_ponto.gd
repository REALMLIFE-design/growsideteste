class_name GavetaDoBilheteDoPonto
extends RefCounted

## Fatia 3167: gaveta onde o cobrador guarda os bilhetes picados

const PRECO_GAVETABILHETE := 8350
const GORJETA_GAVETABILHETE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_GAVETABILHETE)
	comprada = true

static func gorjeta_gavetabilhete() -> int:
	return GORJETA_GAVETABILHETE if comprada else 0
