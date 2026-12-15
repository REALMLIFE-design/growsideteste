extends RefCounted
class_name VasoDeManjericao

## Fatia 192: o vaso de manjericão, comprado na Loja por R$200: o
## vasinho que a vó plantou do lado do côvado — junto com o adubo e
## o ventilador, cada colheita do quintal rende +1 brisa. Cheiro
## bom de vizinho afasta o pulgão e amadurece a flor.

const PRECO_MANJERICAO := 200
const BRISA_EXTRA := 1

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_MANJERICAO):
		return false
	comprada = true
	return true

static func brisa_extra() -> int:
	if comprada:
		return BRISA_EXTRA
	return 0
