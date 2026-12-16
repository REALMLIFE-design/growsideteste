extends RefCounted
class_name RolhaDaAdega

## Fatia 401: a rolha de cortiça que veda direitinho o pinguinho da
## adega, comprada no celular por R$270: garrafa bem vedada rende a
## gorjeta da rolha a cada gelada servida.

const PRECO_ROLHA := 270
const GORJETA_ROLHA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_ROLHA):
		return false
	comprada = true
	return true

static func gorjeta_rolha() -> int:
	if comprada:
		return GORJETA_ROLHA
	return 0
