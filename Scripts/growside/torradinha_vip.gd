extends RefCounted
class_name TorradinhaDoVip

## Fatia 783: cada visita rende +R$11
## a torradinha que vinha do lado do coquetel e ninguem pedia a conta

const PRECO_TORRADINHA := 1207
const GORJETA_TORRADINHA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_TORRADINHA):
		return false
	comprada = true
	return true

static func gorjeta_torradinha() -> int:
	if comprada:
		return GORJETA_TORRADINHA
	return 0
