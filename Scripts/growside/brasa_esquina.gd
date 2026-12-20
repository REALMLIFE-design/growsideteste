extends RefCounted
class_name BrasaDaEsquina

## Fatia 394: o cigarro aceso que o Levi oferta na tremida da esquina,
## comprado no celular por R$230: a brasa acalma o cliente na hora H
## e cada tremida rende o alívio da brasa.

const PRECO_BRASA := 230
const ALIVIO_BRASA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_BRASA):
		return false
	comprada = true
	return true

static func alivio_brasa() -> int:
	if comprada:
		return ALIVIO_BRASA
	return 0
