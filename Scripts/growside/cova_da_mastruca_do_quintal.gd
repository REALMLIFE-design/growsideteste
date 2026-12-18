class_name CovaDaMastrucaDoQuintal
extends RefCounted

## Fatia 2881: a cova da mastruca do quintal germia no frio da serra com o tempero forte e a visita que colhia a folha da mastruca da cova levava o tempero do caldo da vovo e cada visita rendia prata

const PRECO_COVAMASTRUCA := 7492
const GORJETA_COVAMASTRUCA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COVAMASTRUCA)
	comprada = true

static func gorjeta_covamastruca() -> int:
	return GORJETA_COVAMASTRUCA if comprada else 0
