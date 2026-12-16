extends RefCounted
class_name TampaDoCofre

## Fatia 466: a tampinha de madeira que desliza no trilho
## do cofre, comprada por R$266: cada guardada com a tampa
## correndo no trilho rende +R$12 do brinquedo da fechada.

const PRECO_TAMPA := 266
const GORJETA_TAMPA := 12

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_TAMPA):
		return false
	comprada = true
	return true

static func gorjeta_tampa() -> int:
	if comprada:
		return GORJETA_TAMPA
	return 0
