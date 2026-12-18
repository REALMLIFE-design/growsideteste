class_name MoringaDeBarroDoPonto
extends RefCounted

## Fatia 2472: A moringa de barro do ponto, que mantem agua gelada sem geladeira e tem a boca lascada de tanto cliente que bebeu dela.

const PRECO_moribarro := 6265
const GORJETA_moribarro := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_moribarro)
	comprada = true

static func gorjeta_moribarro() -> int:
	return GORJETA_moribarro if comprada else 0
