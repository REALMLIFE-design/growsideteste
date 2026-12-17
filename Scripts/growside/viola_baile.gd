extends RefCounted
class_name ViolaDoBaile

## Fatia 413: a viola de dez cordas que anima a roda antes da venda,
## comprada no celular por R$280: baile embalado em verso rende a
## gorjeta da palhada a cada venda aprovada.

const PRECO_VIOLA := 280
const GORJETA_PALHADA := 12

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_VIOLA):
		return false
	comprada = true
	return true

static func gorjeta_palhada() -> int:
	if comprada:
		return GORJETA_PALHADA
	return 0
