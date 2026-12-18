class_name CaipirinhaDaAdega
extends RefCounted

## Fatia 1845: a caipirinha da adega macetava o limão no pilão do balcão e o fregues que brindava a caipirinha da adega cantava o samba da rádio e cada visita rendia prata

const PRECO_caipirinha := 4384
const GORJETA_caipirinha := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_caipirinha)
	comprada = true

static func gorjeta_caipirinha() -> int:
	return GORJETA_caipirinha if comprada else 0
