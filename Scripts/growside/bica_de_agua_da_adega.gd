class_name BicaDeAguaDaAdega
extends RefCounted

## Fatia 1940: a bica de água da adega jorrava o pouso da fonte no copo do viajante e o fregues que bebia da bica de água da adega sentava na caixa pra contar a estrada e cada visita rendia prata

const PRECO_bicaagua := 4669
const GORJETA_bicaagua := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_bicaagua)
	comprada = true

static func gorjeta_bicaagua() -> int:
	return GORJETA_bicaagua if comprada else 0
