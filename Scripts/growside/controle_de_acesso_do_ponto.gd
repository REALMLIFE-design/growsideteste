class_name ControleDeAcessoDoPonto
extends RefCounted

## Fatia 3736: Controle de Acesso do Ponto, O controle de acesso do ponto de venda organizava a entrada na plataforma..

const PRECO_ACESSO := 9399
const GORJETA_ACESSO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ACESSO)
	comprada = true

static func gorjeta_acesso() -> int:
	return GORJETA_ACESSO if comprada else 0
