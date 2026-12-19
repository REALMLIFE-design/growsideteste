class_name ChavePhilipsDoBar
extends RefCounted

## Fatia 3797: Chave Philips do Bar, A chave Philips do bar apertava os parafusos cruzados dos equipamentos..

const PRECO_FERRAMENTA := 9460
const GORJETA_FERRAMENTA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FERRAMENTA)
	comprada = true

static func gorjeta_ferramenta() -> int:
	return GORJETA_FERRAMENTA if comprada else 0
