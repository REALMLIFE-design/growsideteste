class_name PosteTortoDaEsquina
extends RefCounted

## Fatia 1884: o poste torto da esquina encostava no fio da roupa estendida e a molecada que corrida ao redor do poste torto da esquina usava ele de base na caçada e cada visita rendia prata

const PRECO_postetorto := 4501
const GORJETA_postetorto := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_postetorto)
	comprada = true

static func gorjeta_postetorto() -> int:
	return GORJETA_postetorto if comprada else 0
