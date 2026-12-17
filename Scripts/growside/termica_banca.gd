extends RefCounted
class_name TermicaDaBanca

## Fatia 448: a garrafa térmica de café puro na beirada da banca,
## comprada no celular por R$237: freguês que toma um gole e conversa
## mais rende +R$9 de gorjeta da prosa quentinha.

const PRECO_TERMICA := 237
const GORJETA_TERMICA := 9

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_TERMICA):
		return false
	comprada = true
	return true

static func gorjeta_termica() -> int:
	if comprada:
		return GORJETA_TERMICA
	return 0
