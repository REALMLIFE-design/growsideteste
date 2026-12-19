class_name PoleiroDosPintassilgosDoQuintal
extends RefCounted

## Fatia 2046: o poleiro dos pintassilgos do quintal recebeu o bando da manhã com o graveto firme de sempre e a visita que espantou o bando do poleiro dos pintassilgos do quintal e cada visita rendia prata

const PRECO_POLEIROPAINTASSILGOS := 4987
const GORJETA_POLEIROPAINTASSILGOS := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_POLEIROPAINTASSILGOS)
	comprada = true

static func gorjeta_poleiropaintassilgos() -> int:
	return GORJETA_POLEIROPAINTASSILGOS if comprada else 0
