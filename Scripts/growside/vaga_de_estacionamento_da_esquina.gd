class_name VagaDeEstacionamentoDaEsquina
extends RefCounted

## Fatia 2494: A vaga de estacionamento da esquina, disputada entre caminhao de entrega e carro do carteiro, com leis que so quem mora ali conhece.

const PRECO_vagaestac := 6331
const GORJETA_vagaestac := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_vagaestac)
	comprada = true

static func gorjeta_vagaestac() -> int:
	return GORJETA_vagaestac if comprada else 0
