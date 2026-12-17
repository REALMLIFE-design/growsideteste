extends RefCounted
class_name SireneDaRonda

## Fatia 253: a sirene de bolso da ronda, comprada na Loja por
## R$250. Liga junto com o Grito da Praça: no rush, a quadra inteira
## corre pra comprar antes do movimento passar — cada venda durante
## o rush rende +R$10 de taxa de pressa.

const PRECO_SIRENE := 250
const TAXA_DE_PRESSA := 10

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_SIRENE):
		return false
	comprada = true
	return true

static func taxa_pressa() -> int:
	if comprada and Eventos.ativo("rush"):
		return TAXA_DE_PRESSA
	return 0
