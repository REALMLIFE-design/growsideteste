extends RefCounted
class_name SombrinhaDaBanca

## Fatia 423: a sombrinha de listras que a vó usava na feira, comprada
## no celular por R$240: montada na banca, cada venda da rua rende
## +R$11 de gorjeta do fregues que se abriga do sol na sombrinha.

const PRECO_SOMBRINHA := 240
const GORJETA_SOMBRINHA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_SOMBRINHA):
		return false
	comprada = true
	return true

static func gorjeta_sombrinha() -> int:
	if comprada:
		return GORJETA_SOMBRINHA
	return 0
