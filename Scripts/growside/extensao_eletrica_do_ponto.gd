class_name ExtensaoEletricaDoPonto
extends RefCounted

## Fatia 2332: extensao eletrica chegava longe e cada visita rendia prata

const PRECO_EXTELETR := 5845
const GORJETA_EXTELETR := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_EXTELETR)
	comprada = true

static func gorjeta_exteletr() -> int:
	return GORJETA_EXTELETR if comprada else 0
