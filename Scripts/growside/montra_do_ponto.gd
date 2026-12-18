class_name MontraDoPonto
extends RefCounted

## Fatia 1827: a montra do ponto empilhava as novidades na janela de vidro e a visita que espiava a montra do ponto já entrava com o pacote na mão e cada visita rendia prata

const PRECO_montra := 4330
const GORJETA_montra := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_montra)
	comprada = true

static func gorjeta_montra() -> int:
	return GORJETA_montra if comprada else 0
