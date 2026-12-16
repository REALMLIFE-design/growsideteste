extends RefCounted
class_name PandeirinhoDoEventos

## Fatia 811: cada visita rende +R$11
## o pandeirinho que puxava o forró até o fresta passar

const PRECO_PANDEIRINHO := 1291
const GORJETA_PANDEIRINHO := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_PANDEIRINHO):
		return false
	comprada = true
	return true

static func gorjeta_pandeirinho() -> int:
	if comprada:
		return GORJETA_PANDEIRINHO
	return 0
