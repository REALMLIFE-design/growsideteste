class_name GarrafaDoSucoDoPonto
extends RefCounted

## Fatia 3027: a garrafa do suco do ponto de vidro caseiro trazia o suco de laranja da feira pra viagem e a visita que bebeu da garrafa do suco dividiu o gole com a fila da janela e cada visita rendia prata

const PRECO_GARRAFASUCO := 7930
const GORJETA_GARRAFASUCO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_GARRAFASUCO)
	comprada = true

static func gorjeta_garrafasuco() -> int:
	return GORJETA_GARRAFASUCO if comprada else 0
