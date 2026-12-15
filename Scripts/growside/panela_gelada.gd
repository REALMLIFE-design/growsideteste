extends RefCounted
class_name PanelaDaGelada

## Panela da gelada: R$250 na Loja do celular. A panela de pressão
## do fundo do quintal guardando gelo de verdade: cada gelada
## vendida rende +R$12 de gorjeta, chuva ou sol, dia ou noite.

const PRECO_PANELA := 250
const GORJETA_POR_GELADA := 12

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_PANELA):
		return false
	comprada = true
	return true

static func gorjeta() -> int:
	if comprada:
		return GORJETA_POR_GELADA
	return 0
