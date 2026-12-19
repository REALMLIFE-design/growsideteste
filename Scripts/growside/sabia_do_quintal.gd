class_name SabiaDoQuintal
extends RefCounted

## Fatia 1846: o sabiá do quintal cantava no poleiro da mangueira ao amanhecer e a visita que ouvia o sabiá do quintal acordava sem alarme e cada visita rendia prata

const PRECO_sabia := 4387
const GORJETA_sabia := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_sabia)
	comprada = true

static func gorjeta_sabia() -> int:
	return GORJETA_sabia if comprada else 0
