extends RefCounted
class_name MangaRosaDaRifa

## Fatia 864: cada visita rende +R$11
## a manga rosa que enfeitava a mesa da rifa na feira

const PRECO_MANGA_ROSA := 1450
const GORJETA_MANGA_ROSA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_MANGA_ROSA):
		return false
	comprada = true
	return true

static func gorjeta_manga_rosa() -> int:
	if comprada:
		return GORJETA_MANGA_ROSA
	return 0
