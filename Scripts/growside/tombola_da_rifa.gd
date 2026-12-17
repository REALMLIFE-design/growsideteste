extends RefCounted
class_name TombolaDaRifa

## Fatia 838: cada visita rende +R$11
## a tombola de latão que girava os numeros e soltava a bolinha na mesinha

const PRECO_TOMBOLA := 1372
const GORJETA_TOMBOLA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_TOMBOLA):
		return false
	comprada = true
	return true

static func gorjeta_tombola() -> int:
	if comprada:
		return GORJETA_TOMBOLA
	return 0
