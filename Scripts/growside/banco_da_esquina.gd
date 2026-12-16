extends RefCounted
class_name BancoDaEsquina

## Fatia 566: o banco de madeira pintada de azul
## na esquina, comprado por R$556: cada conversa
## rende +R$11 da gorjeta do vizinho que sentou
## pra descansar e ficou batendo papo.

const PRECO_BANCO := 556
const GORJETA_BANCO := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_BANCO):
		return false
	comprada = true
	return true

static func gorjeta_banco() -> int:
	if comprada:
		return GORJETA_BANCO
	return 0
