class_name ParalelepipedoDaEsquina
extends RefCounted

## Fatia 2574: O paralelepipedo da esquina, solto e tamborilando, que sacode o onibus e conta historia de asfalto.

const PRECO_parapedra := 6571
const GORJETA_parapedra := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_parapedra)
	comprada = true

static func gorjeta_parapedra() -> int:
	return GORJETA_parapedra if comprada else 0
