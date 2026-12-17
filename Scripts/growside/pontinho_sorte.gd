extends RefCounted
class_name PontinhoDaSorte

## Fatia 456: o pontinho de tinta vermelha marcado na borda do
## bilhete, comprado no celular por R$221: bilhete premiado que
## sai com a marca do compadre rende +R$12 de gorjeta da sorte.

const PRECO_PONTINHO := 221
const GORJETA_PONTINHO := 12

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_PONTINHO):
		return false
	comprada = true
	return true

static func gorjeta_pontinho() -> int:
	if comprada:
		return GORJETA_PONTINHO
	return 0
