class_name CarrinhoDePipaDaEsquina
extends RefCounted

## Fatia 1344: o carrinho de pipa na porta da esquina vendia linha e cerol da tarde e a visita que comprava a pipa voltava voando com a meninada no lote e cada visita rendia prata

const PRECO_CARRINHO := 2881
const GORJETA_CARRINHO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CARRINHO)
	comprada = true

static func gorjeta_carrinho() -> int:
	return GORJETA_CARRINHO if comprada else 0
