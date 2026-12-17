extends RefCounted
class_name LuminariaDoPonto

## Fatia 328: a luminaria de LED pendurada na orelha da banca que a
## vó do mercadao doou, comprada no celular por R$240: cada venda da
## rua rende a gorjeta do fregues que enxerga o precinho acesinho.

const PRECO_LUMINARIA := 240
const GORJETA_LUZ := 9

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_LUMINARIA):
		return false
	comprada = true
	return true

static func gorjeta_luz() -> int:
	if comprada:
		return GORJETA_LUZ
	return 0
