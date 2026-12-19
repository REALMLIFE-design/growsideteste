class_name CovaDaPimentaDoQuintal
extends RefCounted

## Fatia 2926: a cova da pimenta do quintal chili no canto do muro e a visita que colheu a pimenta da cova levou o molho forte do almoco da semana e cada visita rendia prata

const PRECO_COVAPIMENTA := 7627
const GORJETA_COVAPIMENTA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_COVAPIMENTA)
	comprada = true

static func gorjeta_covapimenta() -> int:
	return GORJETA_COVAPIMENTA if comprada else 0
