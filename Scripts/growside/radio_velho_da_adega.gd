class_name RadioVelhoDaAdega
extends RefCounted

## Fatia 1320: o rádio de pilha no balcão da adega tocava a moda de viola da tarde e o fregues que cantarolava junto saia da adega mais leve e cada visita rendia prata

const PRECO_RADIO := 2809
const GORJETA_RADIO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_RADIO)
	comprada = true

static func gorjeta_radio() -> int:
	return GORJETA_RADIO if comprada else 0
