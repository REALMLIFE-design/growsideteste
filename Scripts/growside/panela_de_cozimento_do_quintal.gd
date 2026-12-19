class_name PanelaDeCozimentoDoQuintal
extends RefCounted

## Fatia 3828: Panela de Cozimento do Quintal, A panela de cozimento do quintal preparava a comida da roda de sabado..

const PRECO_COZIMENTO := 9491
const GORJETA_COZIMENTO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COZIMENTO)
	comprada = true

static func gorjeta_cozimento() -> int:
	return GORJETA_COZIMENTO if comprada else 0
