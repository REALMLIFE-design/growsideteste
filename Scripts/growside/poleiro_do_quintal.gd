class_name PoleiroDoQuintal
extends RefCounted

## Fatia 1441: o poleiro no canto do galinheiro do quintal era a cama das galinhas e a visita que via as galinhas subindo na fila do poleiro ficava olhando esquecendo da hora e cada visita rendia prata

const PRECO_poleiro := 3172
const GORJETA_poleiro := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_poleiro)
	comprada = true

static func gorjeta_poleiro() -> int:
	return GORJETA_poleiro if comprada else 0
