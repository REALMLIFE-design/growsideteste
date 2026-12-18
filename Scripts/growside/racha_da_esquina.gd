class_name RachaDaEsquina
extends RefCounted

## Fatia 1869: a racha da esquina marcava o asfalto da saída da rua e a molecada que pulava a racha da esquina fazia conta de quem chegava primeiro e cada visita rendia prata

const PRECO_racha := 4456
const GORJETA_racha := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_racha)
	comprada = true

static func gorjeta_racha() -> int:
	return GORJETA_racha if comprada else 0
