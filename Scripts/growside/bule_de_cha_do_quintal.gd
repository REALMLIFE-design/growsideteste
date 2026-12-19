class_name BuleDeChaDoQuintal
extends RefCounted

## Fatia 3587: Bule de Cha do Quintal, O bule de cha do quintal fervia para a roda de conversa da visita..

const PRECO_CHA := 9250
const GORJETA_CHA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CHA)
	comprada = true

static func gorjeta_cha() -> int:
	return GORJETA_CHA if comprada else 0
