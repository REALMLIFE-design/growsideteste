class_name GarrafaDeCachacaDoBar
extends RefCounted

## Fatia 2458: A garrafa de cachaca do fim de feira do bar, que so sai do fundo da prateleira quando aparece amigo de longa data pra beber contando caso.

const PRECO_garrcacha := 6223
const GORJETA_garrcacha := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_garrcacha)
	comprada = true

static func gorjeta_garrcacha() -> int:
	return GORJETA_garrcacha if comprada else 0
