class_name PonteDePescadorDaEsquina
extends RefCounted

## Fatia 2419: A pontezinha de madeira sobre o canal da esquina, onde o seu Zapa pesca nada mas resiste tudo e vira lenda da vizinhanca.

const PRECO_pontepesc := 6106
const GORJETA_pontepesc := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_pontepesc)
	comprada = true

static func gorjeta_pontepesc() -> int:
	return GORJETA_pontepesc if comprada else 0
