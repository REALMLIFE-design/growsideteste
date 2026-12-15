class_name CoolerPortatil
extends RefCounted

## Cooler Portátil: R$230 na Loja do celular. O cooler de isopor
## com alça: cada gelada vendida da adega rende +R$8 de caixinha,
## porque bebum que leva gelado na hora deixa gorjeta.

const PRECO_COOLER := 230
const CAIXINHA_POR_GELADA := 8

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_COOLER):
		return false
	comprada = true
	return true

static func caixinha() -> int:
	if comprada:
		return CAIXINHA_POR_GELADA
	return 0
