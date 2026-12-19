class_name BancaDeFrutaDaEsquina
extends RefCounted

## Fatia 1609: a banca de fruta da esquina empilhava a manga da safra na caixa do caminhão e a visita que escolhia na banca levava o doce da semana e cada visita rendia prata

const PRECO_banca := 3676
const GORJETA_banca := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_banca)
	comprada = true

static func gorjeta_banca() -> int:
	return GORJETA_banca if comprada else 0
