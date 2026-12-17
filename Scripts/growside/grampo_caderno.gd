extends RefCounted
class_name GrampoDoCaderno

## Fatia 437: o grampo de bolha que prende a folha do fiado na capa
## do caderno, comprado no celular por R$225: cada fiado pago com a
## folha presa rende +R$8 de gorjeta do papel que não voa mais.

const PRECO_GRAMPO := 225
const GORJETA_GRAMPO := 8

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_GRAMPO):
		return false
	comprada = true
	return true

static func gorjeta_grampo() -> int:
	if comprada:
		return GORJETA_GRAMPO
	return 0
