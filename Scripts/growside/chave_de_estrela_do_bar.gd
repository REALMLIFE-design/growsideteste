class_name ChaveDeEstrelaDoBar
extends RefCounted

## Fatia 3717: Chave de Estrela do Bar, A chave de estrela do bar apertava os parafusos dos equipamentos..

const PRECO_FERRAMENTA := 9380
const GORJETA_FERRAMENTA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FERRAMENTA)
	comprada = true

static func gorjeta_ferramenta() -> int:
	return GORJETA_FERRAMENTA if comprada else 0
