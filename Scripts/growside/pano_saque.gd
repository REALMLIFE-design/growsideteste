extends RefCounted
class_name PanoDoSaque

## Fatia 391: o pano de prato dobrado na boca do cofre pra moeda
## deslizar sem barulho na hora do saque, comprado no celular por
## R$210: saque cheio de jeito de conta paga e rende a gorjeta
## do pano.

const PRECO_PANO := 210
const GORJETA_SAQUE := 8

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_PANO):
		return false
	comprada = true
	return true

static func deslize_doce() -> int:
	if comprada:
		return GORJETA_SAQUE
	return 0
