extends RefCounted
class_name PalhinhaDoPonto

## Fatia 761: cada visita rende +R$11
## a palhinha remendada do banco que segurava o expediente inteiro

const PRECO_PALHINHA := 1141
const GORJETA_PALHINHA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_PALHINHA):
		return false
	comprada = true
	return true

static func gorjeta_palhinha() -> int:
	if comprada:
		return GORJETA_PALHINHA
	return 0
