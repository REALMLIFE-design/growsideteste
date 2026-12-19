class_name TacaDoVinhoDoAdega
extends RefCounted

## Fatia 3424: Taça do vinho, a taça de vinho na adega servia o gole devagar e alongava a conversa da roda.

const PRECO_TACAVINHO := 9087
const GORJETA_TACAVINHO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TACAVINHO)
	comprada = true

static func gorjeta_tacavinho() -> int:
	return GORJETA_TACAVINHO if comprada else 0
