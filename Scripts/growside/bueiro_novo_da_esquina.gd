class_name BueiroNovoDaEsquina
extends RefCounted

## Fatia 1854: o bueiro novo da esquina chegou com a obra da prefeitura na calçada e a molecada que cavou o bueiro novo da esquina achou uma moeda antiga e cada visita rendia prata

const PRECO_bueironovo := 4411
const GORJETA_bueironovo := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_bueironovo)
	comprada = true

static func gorjeta_bueironovo() -> int:
	return GORJETA_bueironovo if comprada else 0
