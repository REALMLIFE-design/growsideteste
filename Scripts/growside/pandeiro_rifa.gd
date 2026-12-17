extends RefCounted
class_name PandeiroDaRifa

## Fatia 733: cada rifa rende +R$11
## o pandeiro que tocava a roda até o bilhete esgotar

const PRECO_PANDEIRO := 1057
const GORJETA_PANDEIRO := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_PANDEIRO):
		return false
	comprada = true
	return true

static func gorjeta_pandeiro() -> int:
	if comprada:
		return GORJETA_PANDEIRO
	return 0
