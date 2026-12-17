extends RefCounted
class_name GloboDaPista

## Fatia 523: o globo de espelhos que gira no teto do galpão,
## comprado por R$427: cada gelada vendida com o globo girando
## rende +R$11 da gorjeta do freguês que dança olhando o teto.

const PRECO_GLOBO := 427
const GORJETA_GLOBO := 11

static var comprado := false

static func comprar() -> bool:
	if comprado:
		return false
	if not Grana.gastar(PRECO_GLOBO):
		return false
	comprado = true
	return true

static func gorjeta_globo() -> int:
	if comprado:
		return GORJETA_GLOBO
	return 0
