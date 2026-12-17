extends RefCounted
class_name DuplicataDoBoletim

## Fatia 790: cada visita rende +R$11
## a duplicata em duas vias que acabou com a discussao do fiado

const PRECO_DUPLICATA := 1228
const GORJETA_DUPLICATA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_DUPLICATA):
		return false
	comprada = true
	return true

static func gorjeta_duplicata() -> int:
	if comprada:
		return GORJETA_DUPLICATA
	return 0
