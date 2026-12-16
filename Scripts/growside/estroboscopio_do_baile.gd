extends RefCounted
class_name EstroboscopioDoBaile

## Fatia 549: o estroboscopio que pisca no compasso
## do baile, comprado por R$505: cada pista rende +R$11
## da gorjeta de quem dança dentro do flash.

const PRECO_ESTROBOSCOPIO := 505
const GORJETA_ESTROBOSCOPIO := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_ESTROBOSCOPIO):
		return false
	comprada = true
	return true

static func gorjeta_estroboscopio() -> int:
	if comprada:
		return GORJETA_ESTROBOSCOPIO
	return 0
