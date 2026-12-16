extends RefCounted
class_name CordaDoFardo

## Fatia 497: a corda de nylon que amarra o fardo grande
## do armazém, comprada por R$349: cada compra no atacado
## com a carga bem presa rende +R$11 do respeito do
## caminhoneiro que amarra sem medo de derrapar.

const PRECO_CORDA := 349
const GORJETA_CORDA := 11

static var comprado := false

static func comprar() -> bool:
	if comprado:
		return false
	if not Grana.gastar(PRECO_CORDA):
		return false
	comprado = true
	return true

static func gorjeta_corda() -> int:
	if comprado:
		return GORJETA_CORDA
	return 0
