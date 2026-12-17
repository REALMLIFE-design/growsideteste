extends RefCounted
class_name VistoriaDoSeguro

## Fatia 586: a vistoria caprichada que tira
## foto de tudo, comprada por R$616: cada
## apolice rende +R$11 do cliente que viu
## a papelada aprovada de primeira.

const PRECO_VISTORIA := 616
const GORJETA_VISTORIA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_VISTORIA):
		return false
	comprada = true
	return true

static func gorjeta_vistoria() -> int:
	if comprada:
		return GORJETA_VISTORIA
	return 0
