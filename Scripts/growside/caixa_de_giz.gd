extends RefCounted
class_name CaixaDeGiz

## Fatia 318: a caixinha de giz colorido que o Nino guarda no bolso
## da esquina, comprada no celular por R$250: cada oferta aprovada
## rende a gorjeta do poste pelos desenhos na calçada.

const PRECO_CAIXA := 250
const GORJETA_POR_OFERTA := 11

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_CAIXA):
		return false
	comprada = true
	return true

static func gorjeta_calcada() -> int:
	if comprada:
		return GORJETA_POR_OFERTA
	return 0
