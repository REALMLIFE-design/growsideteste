extends RefCounted
class_name CadeiraDoPonto

## Fatia 407: a cadeira de praia que o Nino bota na banca pro fregues
## sentar esperando, comprada no celular por R$270: fregues
## confortável rende a gorjeta da cadeira a cada venda no ponto.

const PRECO_CADEIRA := 270
const GORJETA_CADEIRA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_CADEIRA):
		return false
	comprada = true
	return true

static func gorjeta_cadeira() -> int:
	if comprada:
		return GORJETA_CADEIRA
	return 0
