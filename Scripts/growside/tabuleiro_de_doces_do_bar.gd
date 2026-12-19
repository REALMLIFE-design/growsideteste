class_name TabuleiroDeDocesDoBar
extends RefCounted

## Fatia 3658: Tabuleiro de Doces do Bar, O tabuleiro de doces do bar trazia a sobremesa da casa para a visita..

const PRECO_DOCES := 9321
const GORJETA_DOCES := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_DOCES)
	comprada = true

static func gorjeta_doces() -> int:
	return GORJETA_DOCES if comprada else 0
