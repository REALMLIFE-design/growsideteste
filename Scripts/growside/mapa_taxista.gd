extends RefCounted
class_name MapaDoTaxista

## Fatia 303: o mapa amassado da quebrada que o Nino abre no
## painel do carro, comprado no celular por R$220: cada corrida
## rende +R$9 de atalho cobrado do passageiro.

const PRECO_MAPA := 220
const ATALHO_POR_CORRIDA := 9

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_MAPA):
		return false
	comprada = true
	return true

static func atalho() -> int:
	if comprada:
		return ATALHO_POR_CORRIDA
	return 0
