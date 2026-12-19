class_name ChaveTorxDoBar
extends RefCounted

## Fatia 3767: Chave Torx do Bar, A chave Torx do bar apertava os parafusos estrelados dos aparelhos..

const PRECO_FERRAMENTA := 9430
const GORJETA_FERRAMENTA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FERRAMENTA)
	comprada = true

static func gorjeta_ferramenta() -> int:
	return GORJETA_FERRAMENTA if comprada else 0
