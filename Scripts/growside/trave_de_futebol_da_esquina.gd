class_name TraveDeFutebolDaEsquina
extends RefCounted

## Fatia 2469: A trave de futebol da esquina, feita de duas pedras e um galho, onde o jogo de rua so acaba quando acende a luz do poste.

const PRECO_travfuteb := 6256
const GORJETA_travfuteb := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_travfuteb)
	comprada = true

static func gorjeta_travfuteb() -> int:
	return GORJETA_travfuteb if comprada else 0
