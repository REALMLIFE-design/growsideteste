class_name ChaveDeFendaDoBar
extends RefCounted

## Fatia 3697: Chave de Fenda do Bar, A chave de fenda do bar consertava os pequenos aparelhos da casa..

const PRECO_FERRAMENTA := 9360
const GORJETA_FERRAMENTA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FERRAMENTA)
	comprada = true

static func gorjeta_ferramenta() -> int:
	return GORJETA_FERRAMENTA if comprada else 0
