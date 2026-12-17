extends RefCounted
class_name PlantinhaDoPonto

## Fatia 787: cada visita rende +R$11
## a plantinha na janela que fazia o ponto parecer casa de gente

const PRECO_PLANTINHA := 1219
const GORJETA_PLANTINHA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_PLANTINHA):
		return false
	comprada = true
	return true

static func gorjeta_plantinha() -> int:
	if comprada:
		return GORJETA_PLANTINHA
	return 0
