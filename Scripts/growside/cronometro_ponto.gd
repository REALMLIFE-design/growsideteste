extends RefCounted
class_name CronometroDoPonto

## Fatia 696: cada visita rende +R$11
## o cronometro que media o segundo da banca

const PRECO_CRONOMETRO := 946
const GORJETA_CRONOMETRO := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_CRONOMETRO):
		return false
	comprada = true
	return true

static func gorjeta_cronometro() -> int:
	if comprada:
		return GORJETA_CRONOMETRO
	return 0
