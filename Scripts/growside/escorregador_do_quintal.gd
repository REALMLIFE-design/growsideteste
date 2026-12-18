class_name EscorregadorDoQuintal
extends RefCounted

## Fatia 1636: o escorregador do quintal reunia a gargalhada da criançada no sábado e a visita que empurrava o escorregador ficava pro lanche da tarde e cada visita rendia prata

const PRECO_escorregador := 3757
const GORJETA_escorregador := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_escorregador)
	comprada = true

static func gorjeta_escorregador() -> int:
	return GORJETA_escorregador if comprada else 0
