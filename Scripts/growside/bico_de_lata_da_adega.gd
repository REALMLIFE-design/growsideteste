class_name BicoDeLataDaAdega
extends RefCounted

## Fatia 2455: O bico de lata soldado no barril da adega, invencao do fundador que ninguem troca porque nunca pingou uma gota a mais.

const PRECO_bicolata := 6214
const GORJETA_bicolata := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_bicolata)
	comprada = true

static func gorjeta_bicolata() -> int:
	return GORJETA_bicolata if comprada else 0
