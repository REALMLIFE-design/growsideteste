class_name PanelaDeErvilhaDoQuintal
extends RefCounted

## Fatia 3738: Panela de Ervilha do Quintal, A panela de ervilha do quintal cozinhava a sopa da visita no almoco..

const PRECO_ERVILHA := 9401
const GORJETA_ERVILHA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ERVILHA)
	comprada = true

static func gorjeta_ervilha() -> int:
	return GORJETA_ERVILHA if comprada else 0
