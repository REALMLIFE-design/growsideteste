class_name PosteDeOndaDaEsquina
extends RefCounted

## Fatia 2049: o poste de onda da esquina curvou com o vento da baixada com a chapa batendo de sempre e a molecada que encostou o ouvido no poste de onda da esquina e cada visita rendia prata

const PRECO_POSTEONDA := 4996
const GORJETA_POSTEONDA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_POSTEONDA)
	comprada = true

static func gorjeta_posteonda() -> int:
	return GORJETA_POSTEONDA if comprada else 0
