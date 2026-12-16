extends RefCounted
class_name PalcoDoEventos

## Fatia 667: cada visita rende +R$11
## o palco que subia na rua em uma tarde

const PRECO_PALCO := 859
const GORJETA_PALCO := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_PALCO):
		return false
	comprada = true
	return true

static func gorjeta_palco() -> int:
	if comprada:
		return GORJETA_PALCO
	return 0
