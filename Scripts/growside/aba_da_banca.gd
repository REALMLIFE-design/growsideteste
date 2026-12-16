extends RefCounted
class_name AbaDaBanca

## Fatia 481: a aba de palha que o Nino prende na testa
## na hora de fechar a venda na rua, comprada por R$317:
## cada venda no ponto com a aba na testa rende
## +R$11 do fregues descansado na sombra.

const PRECO_ABA := 317
const GORJETA_ABA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_ABA):
		return false
	comprada = true
	return true

static func gorjeta_aba() -> int:
	if comprada:
		return GORJETA_ABA
	return 0
