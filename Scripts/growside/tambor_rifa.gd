extends RefCounted
class_name TamborDaRifa

## Fatia 603: o tambor de madeira que roda
## antes do numero cantado, comprado por
## R$667: cada visita rende +R$11 do
## suspense da bolinha que sobe.

const PRECO_TAMBOR := 667
const GORJETA_TAMBOR := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_TAMBOR):
		return false
	comprada = true
	return true

static func gorjeta_tambor() -> int:
	if comprada:
		return GORJETA_TAMBOR
	return 0
