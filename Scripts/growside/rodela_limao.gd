extends RefCounted
class_name RodelaDeLimao

## Fatia 375: a rodela de limão que a vó corta fina pra copo,
## comprada no celular por R$260: toda gelada servida com a rodela
## fica chique e rende a gorjeta do limão na beirada do copo.

const PRECO_RODELA := 260
const GORJETA_LIMAO := 9

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_RODELA):
		return false
	comprada = true
	return true

static func rodela_limao() -> int:
	if comprada:
		return GORJETA_LIMAO
	return 0
