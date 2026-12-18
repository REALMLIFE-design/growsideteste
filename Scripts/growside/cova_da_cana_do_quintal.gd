class_name CovaDaCanaDoQuintal
extends RefCounted

## Fatia 2931: a cova da cana do quintal crescia no canto úmido do muro e a visita que descascou a cana da cova mastigou o caldo doce da tarde e cada visita rendia prata

const PRECO_COVACANA := 7642
const GORJETA_COVACANA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COVACANA)
	comprada = true

static func gorjeta_covacana() -> int:
	return GORJETA_COVACANA if comprada else 0
