extends RefCounted
class_name BanquinhoDoPoste

## Fatia 438: o banquinho dobrável que o Levi carrega no varal,
## comprado no celular por R$235: com o cliente sentado na altura
## certa, cada venda aprovada na esquina rende +R$10 de gorjeta.

const PRECO_BANQUINHO := 235
const GORJETA_BANQUINHO := 10

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_BANQUINHO):
		return false
	comprada = true
	return true

static func gorjeta_banquinho() -> int:
	if comprada:
		return GORJETA_BANQUINHO
	return 0
