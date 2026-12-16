extends RefCounted
class_name FogueiraDoEventos

## Fatia 889: cada visita rende +R$11
## a fogueira de sao joao que reunia a rua inteira no evento

const PRECO_FOGUEIRA := 1525
const GORJETA_FOGUEIRA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_FOGUEIRA):
		return false
	comprada = true
	return true

static func gorjeta_fogueira() -> int:
	if comprada:
		return GORJETA_FOGUEIRA
	return 0
