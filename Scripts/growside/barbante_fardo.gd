extends RefCounted
class_name BarbanteDoFardo

## Fatia 449: o rolo de barbante de sisal amarrando o fardo do lote,
## comprado no celular por R$229: lote que chega amarrado sem espalhar
## no caminhão rende +R$10 de gorjeta do fardo travado.

const PRECO_BARBANTE := 229
const GORJETA_BARBANTE := 10

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_BARBANTE):
		return false
	comprada = true
	return true

static func gorjeta_barbante() -> int:
	if comprada:
		return GORJETA_BARBANTE
	return 0
