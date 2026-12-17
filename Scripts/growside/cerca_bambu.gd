extends RefCounted
class_name CercaDeBambu

## Fatia 343: a cerca de bambu que o Nino trançou em volta do cova
## do quintal, comprada no celular por R$220: muda protegida do vento
## e do curioso de fora rende a brisa da segurança a cada plantio.

const PRECO_CERCA := 220
const BRISA_POR_PLANTIO := 3

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_CERCA):
		return false
	comprada = true
	return true

static func brisa_cerca() -> int:
	if comprada:
		return BRISA_POR_PLANTIO
	return 0
