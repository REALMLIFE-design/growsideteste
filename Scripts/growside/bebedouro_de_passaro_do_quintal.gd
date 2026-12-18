class_name BebedouroDePássaroDoQuintal
extends RefCounted

## Fatia 1541: o bebedouro de pássaro do quintal recebia o sabiá da manhã e a visita que ouvia o banho do pássaro começava o dia sorrindo e cada visita rendia prata

const PRECO_bebedouropassaro := 3472
const GORJETA_bebedouropassaro := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_bebedouropassaro)
	comprada = true

static func gorjeta_bebedouropassaro() -> int:
	return GORJETA_bebedouropassaro if comprada else 0
