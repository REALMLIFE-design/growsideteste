extends RefCounted
class_name FogosEventos

## Fatia 641: os fogos que o tio
## soltava de meia-noite, comprados
## por R$781: cada visita rende +R$11
## do estouro que a rua
## inteira aplaude.

const PRECO_FOGOS := 781
const GORJETA_FOGOS := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_FOGOS):
		return false
	comprada = true
	return true

static func gorjeta_fogos() -> int:
	if comprada:
		return GORJETA_FOGOS
	return 0
