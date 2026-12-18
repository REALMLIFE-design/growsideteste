class_name TampaDaMoringaDoAdego
extends RefCounted

## Fatia 2845: a tampa da moringa do adego de pratinho batido guardava o cafe do meio dia da poeira e a visita que levantava a tampa da moringa recebia o vapor do cafe pronto e cada visita rendia prata

const PRECO_TAMPAMORINGA := 7384
const GORJETA_TAMPAMORINGA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TAMPAMORINGA)
	comprada = true

static func gorjeta_tampamoringa() -> int:
	return GORJETA_TAMPAMORINGA if comprada else 0
