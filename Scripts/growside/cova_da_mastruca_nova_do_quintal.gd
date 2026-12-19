class_name CovaDaMastrucaNovaDoQuintal
extends RefCounted

## Fatia 3111: a cova da mastruca nova do quintal brotou o pé forte na terra batida do canto e a visita que cortou a mastruca nova da cova levou o tempero forte do caldo e cada visita rendia prata

const PRECO_COVAMASTRUCANOVA := 8182
const GORJETA_COVAMASTRUCANOVA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COVAMASTRUCANOVA)
	comprada = true

static func gorjeta_covamastrucanova() -> int:
	return GORJETA_COVAMASTRUCANOVA if comprada else 0
