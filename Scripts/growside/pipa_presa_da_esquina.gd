class_name PipaPresaDaEsquina
extends RefCounted

## Fatia 1919: a pipa presa da esquina ficava empinada no fio da antena da casa vermelha e a molecada que mirava a pipa presa da esquina apostava a linha inteira no vento e cada visita rendia prata

const PRECO_pipapresa := 4606
const GORJETA_pipapresa := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_pipapresa)
	comprada = true

static func gorjeta_pipapresa() -> int:
	return GORJETA_pipapresa if comprada else 0
