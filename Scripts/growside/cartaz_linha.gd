extends RefCounted
class_name CartazDaLinha

## Fatia 387: o cartaz de papel kraft que o Levi prega no poste da
## parada, comprado no celular por R$220: o fregues do bonde vê o
## cartaz, puxa conversa, paga o bico sem relinchá — e cada
## cobrança aprovada rende a gorjeta do cartaz.

const PRECO_CARTAZ := 220
const GORJETA_CARTAZ := 8

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_CARTAZ):
		return false
	comprada = true
	return true

static func cartaz_na_parada() -> int:
	if comprada:
		return GORJETA_CARTAZ
	return 0
