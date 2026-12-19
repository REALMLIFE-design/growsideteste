class_name ChavePhillipsDoBar
extends RefCounted

## Fatia 3727: Chave Phillips do Bar, A chave Phillips do bar apertava os parafusos dos aparelhos da casa..

const PRECO_FERRAMENTA := 9390
const GORJETA_FERRAMENTA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FERRAMENTA)
	comprada = true

static func gorjeta_ferramenta() -> int:
	return GORJETA_FERRAMENTA if comprada else 0
