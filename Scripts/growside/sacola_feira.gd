extends RefCounted
class_name SacolaDaFeira

## Fatia 311: a sacola de pano que o Levi estica no balcão do
## mercado, comprada no celular por R$220: cada semente comprada
## rende o descontinho da sacola de volta no caixa.

const PRECO_SACOLA := 220
const DESCONTO_POR_SEMENTE := 8

static var comprada := false

static func comprar() -> bool:
	if comprada:
		return false
	if not Grana.gastar(PRECO_SACOLA):
		return false
	comprada = true
	return true

static func descontinho() -> int:
	if comprada:
		return DESCONTO_POR_SEMENTE
	return 0
