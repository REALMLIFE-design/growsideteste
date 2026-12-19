class_name MelanciaDoQuintal
extends RefCounted

## Fatia 1791: a melancia do quintal amadurecia no canteiro do fundo e a visita que colhia a melancia do quintal levava as fatias pra varanda e cada visita rendia prata

const PRECO_melancia := 4222
const GORJETA_melancia := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_melancia)
	comprada = true

static func gorjeta_melancia() -> int:
	return GORJETA_melancia if comprada else 0
