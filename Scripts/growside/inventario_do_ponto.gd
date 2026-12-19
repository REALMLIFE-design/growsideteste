class_name InventarioDoPonto
extends RefCounted

## Fatia 3716: Inventario do Ponto, O inventario do ponto de venda listava todos os materiais da plataforma..

const PRECO_INVENTARIO := 9379
const GORJETA_INVENTARIO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_INVENTARIO)
	comprada = true

static func gorjeta_inventario() -> int:
	return GORJETA_INVENTARIO if comprada else 0
