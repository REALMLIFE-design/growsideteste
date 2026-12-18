class_name CordaDeRoupaDoQuintal
extends RefCounted

## Fatia 1611: a corda de roupa do quintal estendia a camisa do domingo entre os postes e a visita que via a roupa na corda sabia que a casa estava viva e cada visita rendia prata

const PRECO_corda := 3682
const GORJETA_corda := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_corda)
	comprada = true

static func gorjeta_corda() -> int:
	return GORJETA_corda if comprada else 0
