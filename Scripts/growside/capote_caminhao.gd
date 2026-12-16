extends RefCounted
class_name CapoteDoCaminhao

## Fatia 457: o capote de lona impermeável que cobre a carga da roça,
## comprado no celular por R$246: encomenda da fazenda que chega seca
## mesmo na chuva rende +R$11 de caixinha do capote fechado.

const PRECO_CAPOTE := 246
const CAIXINHA_CAPOTE := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_CAPOTE):
		return false
	comprada = true
	return true

static func caixinha_capote() -> int:
	if comprada:
		return CAIXINHA_CAPOTE
	return 0
