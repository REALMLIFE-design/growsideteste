class_name TesouraDePodaDoQuintal
extends RefCounted

## Fatia 3603: Tesoura de Poda do Quintal, A tesoura de poda do quintal deixava as arvores bonitas para o baile da vizinha..

const PRECO_PODA := 9266
const GORJETA_PODA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PODA)
	comprada = true

static func gorjeta_poda() -> int:
	return GORJETA_PODA if comprada else 0
