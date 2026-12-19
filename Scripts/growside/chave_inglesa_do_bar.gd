class_name ChaveInglesaDoBar
extends RefCounted

## Fatia 3707: Chave Inglesa do Bar, A chave inglesa do bar ajustava os equipamentos da casa com facilidade..

const PRECO_FERRAMENTA := 9370
const GORJETA_FERRAMENTA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FERRAMENTA)
	comprada = true

static func gorjeta_ferramenta() -> int:
	return GORJETA_FERRAMENTA if comprada else 0
