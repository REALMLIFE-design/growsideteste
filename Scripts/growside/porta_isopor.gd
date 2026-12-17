extends RefCounted
class_name PortaIsopor

## Fatia 483: o porta-isopor de fita adesiva firme na parede
## da adega, comprado por R$319: cada gelada vendida
## com o isopor no lugar rende +R$10 da parede organizada.

const PRECO_PORTA := 319
const GORJETA_PORTA := 10

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_PORTA):
		return false
	comprada = true
	return true

static func gorjeta_organizada() -> int:
	if comprada:
		return GORJETA_PORTA
	return 0
