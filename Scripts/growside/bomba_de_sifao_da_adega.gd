class_name BombaDeSifaoDaAdega
extends RefCounted

## Fatia 2480: A bomba de sifao da adega, que encheu garrafa de refrigerante da vizinhanca e hoje funciona por orgulho, nao por lucro.

const PRECO_bomsifao := 6289
const GORJETA_bomsifao := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_bomsifao)
	comprada = true

static func gorjeta_bomsifao() -> int:
	return GORJETA_bomsifao if comprada else 0
