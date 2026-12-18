class_name GatoDoQuintal
extends RefCounted

## Fatia 1766: o gato do quintal dormia esticado no muro do terreiro e a visita que fazia carinho no gato do quintal voltava só pra ver ele de novo e cada visita rendia prata

const PRECO_gato := 4147
const GORJETA_gato := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_gato)
	comprada = true

static func gorjeta_gato() -> int:
	return GORJETA_gato if comprada else 0
