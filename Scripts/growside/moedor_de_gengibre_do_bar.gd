class_name MoedorDeGengibreDoBar
extends RefCounted

## Fatia 3932: Moedor de Gengibre do Bar, O gengibre era moido para as bebidas do bar..

const PRECO_GENGIBRE := 9595
const GORJETA_GENGIBRE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_GENGIBRE)
	comprada = true

static func gorjeta_gengibre() -> int:
	return GORJETA_GENGIBRE if comprada else 0
