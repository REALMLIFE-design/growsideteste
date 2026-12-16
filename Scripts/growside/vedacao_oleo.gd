extends RefCounted
class_name VedacaoDoOleo

## Fatia 754: cada visita rende +R$11
## a vedacao que encerrava a fuga e deixava o motor limpo

const PRECO_VEDACAO := 1120
const GORJETA_VEDACAO := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_VEDACAO):
		return false
	comprada = true
	return true

static func gorjeta_vedacao() -> int:
	if comprada:
		return GORJETA_VEDACAO
	return 0
