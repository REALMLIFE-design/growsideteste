class_name ChaveAllenDoBar
extends RefCounted

## Fatia 3747: Chave Allen do Bar, A chave Allen do bar ajustava os parafusos internos dos aparelhos..

const PRECO_FERRAMENTA := 9410
const GORJETA_FERRAMENTA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FERRAMENTA)
	comprada = true

static func gorjeta_ferramenta() -> int:
	return GORJETA_FERRAMENTA if comprada else 0
