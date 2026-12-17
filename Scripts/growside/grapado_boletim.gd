extends RefCounted
class_name GrapadoDoBoletim

## Fatia 458: o grampo metálico que fecha o boletim da temporada,
## comprado no celular por R$223: prêmio de fim de ciclo entregue
## numa folha bem presa rende +R$10 de gorjeta da conta acertada.

const PRECO_GRAPADO := 223
const GORJETA_GRAPADO := 10

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_GRAPADO):
		return false
	comprada = true
	return true

static func gorjeta_grapado() -> int:
	if comprada:
		return GORJETA_GRAPADO
	return 0
