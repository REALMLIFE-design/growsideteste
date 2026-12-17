extends RefCounted
class_name CoadorDaSede

## Fatia 568: o coador de pano novinho da sede,
## comprado por R$562: cada cafezinho rende +R$11
## da gorjeta do freguês que tomou o café sem
## um grão de pó na xícara.

const PRECO_COADOR := 562
const GORJETA_COADOR := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_COADOR):
		return false
	comprada = true
	return true

static func gorjeta_coador() -> int:
	if comprada:
		return GORJETA_COADOR
	return 0
