class_name ChaveDeTorxDoBar
extends RefCounted

## Fatia 3777: Chave de Torx do Bar, A chave de Torx do bar apertava os parafusos estrelados dos equipamentos..

const PRECO_FERRAMENTA := 9440
const GORJETA_FERRAMENTA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FERRAMENTA)
	comprada = true

static func gorjeta_ferramenta() -> int:
	return GORJETA_FERRAMENTA if comprada else 0
