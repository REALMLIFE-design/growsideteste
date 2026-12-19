class_name CarrinhoDeComprasDaEsquina
extends RefCounted

## Fatia 3586: Carrinho de Compras da Esquina, O carrinho de compras da esquina levava a visita ate a porta de casa..

const PRECO_COMPRAS := 9249
const GORJETA_COMPRAS := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COMPRAS)
	comprada = true

static func gorjeta_compras() -> int:
	return GORJETA_COMPRAS if comprada else 0
