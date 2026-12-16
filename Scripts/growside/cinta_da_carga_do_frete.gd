extends RefCounted
class_name CintaDaCargaDoFrete

## Fatia 544: a cinta de catraca que aperta a carga
## da moto do frete, comprada por R$490: cada corrida
## rende +R$11 da gorjeta da carga que nao danca na
## lombada.

const PRECO_CINTA := 490
const GORJETA_CINTA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_CINTA):
		return false
	comprada = true
	return true

static func gorjeta_cinta() -> int:
	if comprada:
		return GORJETA_CINTA
	return 0
