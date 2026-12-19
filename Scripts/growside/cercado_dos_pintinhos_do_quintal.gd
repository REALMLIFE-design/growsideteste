class_name CercadoDosPintinhosDoQuintal
extends RefCounted

## Fatia 2421: O cercado de telinha no quintal, onde os pintinhos recem-chegados piam sem parar e viraram o despertador oficial da casa.

const PRECO_cercadopint := 6112
const GORJETA_cercadopint := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_cercadopint)
	comprada = true

static func gorjeta_cercadopint() -> int:
	return GORJETA_cercadopint if comprada else 0
