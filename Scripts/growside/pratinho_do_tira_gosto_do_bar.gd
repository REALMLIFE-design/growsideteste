class_name PratinhoDoTiraGostoDoBar
extends RefCounted

## Fatia 2948: o pratinho do tira gosto do bar de louça craquelada vinha cheio de mandioca frita de graça e a visita que limpou o pratinho do tira gosto pediu a segunda rodada sem pedir e cada visita rendia prata

const PRECO_PRATINHOTIRAGOSTO := 7693
const GORJETA_PRATINHOTIRAGOSTO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PRATINHOTIRAGOSTO)
	comprada = true

static func gorjeta_pratinhotiragosto() -> int:
	return GORJETA_PRATINHOTIRAGOSTO if comprada else 0
