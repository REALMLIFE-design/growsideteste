extends RefCounted
class_name CerdinhaDoCanteiro

## Fatia 514: a cerdinha de sisal que cerca o canteiro
## do quintal e impede o pé de entrar, comprada por R$400:
## cada colheita feita com o canteiro cercado rende +R$11
## da gorjeta do matinho que ninguém pisou.

const PRECO_CERDINHA := 400
const GORJETA_CERDINHA := 11

static var comprado := false

static func comprar() -> bool:
	if comprado:
		return false
	if not Grana.gastar(PRECO_CERDINHA):
		return false
	comprado = true
	return true

static func gorjeta_cerdinha() -> int:
	if comprado:
		return GORJETA_CERDINHA
	return 0
