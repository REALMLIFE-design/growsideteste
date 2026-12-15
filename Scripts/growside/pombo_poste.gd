extends RefCounted
class_name PomboDoPoste

## Fatia 341: o pombo gordo que mora no poste da esquina, alimentado
## com migalhas, comprado no celular por R$240: cliente gosta do
## pombo, senta no banco e deixa a gorjeta da companhia em cada
## venda aprovada.

const PRECO_POMBO := 240
const GORJETA_POR_VENDA := 9

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_POMBO):
		return false
	comprada = true
	return true

static func gorjeta_pombo() -> int:
	if comprada:
		return GORJETA_POR_VENDA
	return 0
