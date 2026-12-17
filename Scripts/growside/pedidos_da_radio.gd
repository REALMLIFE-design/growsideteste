extends RefCounted
class_name PedidosDaRadio

## Fatia 324: o radinho de pilha no painel que o taxista sintoniza
## no pedidinho, comprado no celular por R$210: cada corrida rende
## a gorjeta do passageiro que pedia a musica no pedidinho.

const PRECO_RADIO := 210
const GORJETA_POR_PEDIDO := 7

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_RADIO):
		return false
	comprada = true
	return true

static func gorjeta_pedido() -> int:
	if comprada:
		return GORJETA_POR_PEDIDO
	return 0
