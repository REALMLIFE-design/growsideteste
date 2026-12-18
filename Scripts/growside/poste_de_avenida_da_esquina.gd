class_name PosteDeAvenidaDaEsquina
extends RefCounted

## Fatia 2139: o poste de avenida da esquina acendia o cruzamento antes do anoitecer e cada visita rendia prata

const PRECO_POSTEAVEN := 5266
const GORJETA_POSTEAVEN := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_POSTEAVEN)
	comprada = true

static func gorjeta_posteaven() -> int:
	return GORJETA_POSTEAVEN if comprada else 0
