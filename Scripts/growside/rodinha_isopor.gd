extends RefCounted
class_name RodinhaDoIsopor

## Fatia 340: as rodinhas de skate que o Nino parafusou embaixo do
## isopor da adega, compradas no celular por R$210: o entregador
## desce o pacote liso pela rampa e rende a gorjeta da chegada
## fácil em cada reposição.

const PRECO_RODINHA := 210
const GORJETA_POR_PACOTE := 12

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_RODINHA):
		return false
	comprada = true
	return true

static func gorjeta_chegada() -> int:
	if comprada:
		return GORJETA_POR_PACOTE
	return 0
