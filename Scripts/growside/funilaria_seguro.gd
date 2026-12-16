extends RefCounted
class_name FunilariaDoSeguro

## Fatia 781: cada visita rende +R$11
## a funilaria que desfazia o amassado antes do seguro abrir a boca

const PRECO_FUNILARIA := 1201
const GORJETA_FUNILARIA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_FUNILARIA):
		return false
	comprada = true
	return true

static func gorjeta_funilaria() -> int:
	if comprada:
		return GORJETA_FUNILARIA
	return 0
