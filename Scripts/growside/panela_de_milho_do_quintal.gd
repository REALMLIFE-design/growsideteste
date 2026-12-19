class_name PanelaDeMilhoDoQuintal
extends RefCounted

## Fatia 3728: Panela de Milho do Quintal, A panela de milho do quintal cozinhava a canjica da roda de sabado..

const PRECO_MILHO := 9391
const GORJETA_MILHO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_MILHO)
	comprada = true

static func gorjeta_milho() -> int:
	return GORJETA_MILHO if comprada else 0
