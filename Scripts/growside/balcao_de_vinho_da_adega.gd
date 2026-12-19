class_name BalcaoDeVinhoDaAdega
extends RefCounted

## Fatia 2450: O balcao de vinho no fundo da adega, com as taças penduradas de cabeca pra baixo e a rolha de brinde guardada em vidro.

const PRECO_balcaovinho := 6199
const GORJETA_balcaovinho := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_balcaovinho)
	comprada = true

static func gorjeta_balcaovinho() -> int:
	return GORJETA_balcaovinho if comprada else 0
