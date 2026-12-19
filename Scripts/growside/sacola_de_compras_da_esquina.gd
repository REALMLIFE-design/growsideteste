class_name SacolaDeComprasDaEsquina
extends RefCounted

## Fatia 3604: Sacola de Compras da Esquina, A sacola de compras da esquina carregava os pedidos da visita ate em casa..

const PRECO_SACOLA := 9267
const GORJETA_SACOLA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_SACOLA)
	comprada = true

static func gorjeta_sacola() -> int:
	return GORJETA_SACOLA if comprada else 0
