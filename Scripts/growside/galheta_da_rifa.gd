extends RefCounted
class_name GalhetaDaRifa

## Fatia 890: cada visita rende +R$11
## a galheta de lata onde giravam os bilhetes da rifa ate sair o premiado

const PRECO_GALHETA := 1528
const GORJETA_GALHETA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_GALHETA):
		return false
	comprada = true
	return true

static func gorjeta_galheta() -> int:
	if comprada:
		return GORJETA_GALHETA
	return 0
