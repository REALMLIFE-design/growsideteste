extends RefCounted
class_name CacimbaDoPonto

## Fatia 317: a cacimbinha de agua gelada que o Levi deixa do lado
## do ponto, comprada no celular por R$270: cada venda da rua rende a
## gorjeta do fregues que mata a sede na cacimba.

const PRECO_CACIMBA := 270
const GORJETA_POR_VENDA := 12

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_CACIMBA):
		return false
	comprada = true
	return true

static func gorjeta_sede() -> int:
	if comprada:
		return GORJETA_POR_VENDA
	return 0
