class_name ChaveSextavadaDoBar
extends RefCounted

## Fatia 3787: Chave Sextavada do Bar, A chave sextavada do bar apertava as porcas hexagonais dos equipamentos..

const PRECO_FERRAMENTA := 9450
const GORJETA_FERRAMENTA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FERRAMENTA)
	comprada = true

static func gorjeta_ferramenta() -> int:
	return GORJETA_FERRAMENTA if comprada else 0
