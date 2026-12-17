extends RefCounted
class_name ClampoDoBoletim

## Fatia 738: cada visita rende +R$11
## o clampo que juntava as notas que nao podiam se perder

const PRECO_CLAMPO := 1072
const GORJETA_CLAMPO := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_CLAMPO):
		return false
	comprada = true
	return true

static func gorjeta_clampo() -> int:
	if comprada:
		return GORJETA_CLAMPO
	return 0
