class_name PetecaDaEsquina
extends RefCounted

## Fatia 3623: Peteca da Esquina, A peteca da esquina animava a pelada da visita no fim da tarde..

const PRECO_JOGO := 9286
const GORJETA_JOGO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_JOGO)
	comprada = true

static func gorjeta_jogo() -> int:
	return GORJETA_JOGO if comprada else 0
