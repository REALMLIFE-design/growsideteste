extends RefCounted
class_name CoqueiroDoEventos

## Fatia 863: cada visita rende +R$11
## o coqueiro que dava sombra na praça durante a festa do evento

const PRECO_COQUEIRO := 1447
const GORJETA_COQUEIRO := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_COQUEIRO):
		return false
	comprada = true
	return true

static func gorjeta_coqueiro() -> int:
	if comprada:
		return GORJETA_COQUEIRO
	return 0
