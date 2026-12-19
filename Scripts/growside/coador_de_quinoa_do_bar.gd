class_name CoadorDeQuinoaDoBar
extends RefCounted

## Fatia 4057: Coador de Quinoa do Bar, O coador de quinoa do bar preparava a bebida da visita..

const PRECO_QUINOA_COADOR := 9720
const GORJETA_QUINOA_COADOR := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_QUINOA_COADOR)
	comprada = true

static func gorjeta_quinoa_coador() -> int:
	return GORJETA_QUINOA_COADOR if comprada else 0
