class_name RodapeDeEntradaDoQuintal
extends RefCounted

## Fatia 2166: o rodapé de entrada do quintal vestia a porta dos fundos na madeira de sempre e cada visita rendia prata

const PRECO_RODAENTRADA := 5347
const GORJETA_RODAENTRADA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_RODAENTRADA)
	comprada = true

static func gorjeta_rodaentrada() -> int:
	return GORJETA_RODAENTRADA if comprada else 0
