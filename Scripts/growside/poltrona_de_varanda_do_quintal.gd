class_name PoltronaDeVarandaDoQuintal
extends RefCounted

## Fatia 2506: A poltrona da varanda do quintal, estofada com sobra de capa de sofa, onde o dono dorme a sesta ouvindo o be te vi.

const PRECO_polvaranda := 6367
const GORJETA_polvaranda := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_polvaranda)
	comprada = true

static func gorjeta_polvaranda() -> int:
	return GORJETA_polvaranda if comprada else 0
