class_name ChaveDeBocaDoBar
extends RefCounted

## Fatia 3737: Chave de Boca do Bar, A chave de boca do bar apertava as porcas dos equipamentos da casa..

const PRECO_FERRAMENTA := 9400
const GORJETA_FERRAMENTA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FERRAMENTA)
	comprada = true

static func gorjeta_ferramenta() -> int:
	return GORJETA_FERRAMENTA if comprada else 0
