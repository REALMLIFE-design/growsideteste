class_name CatracaDoPonto
extends RefCounted

## Fatia 3646: Catraca do Ponto, A catraca do ponto de venda controlava a entrada na plataforma..

const PRECO_ACESSO := 9309
const GORJETA_ACESSO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ACESSO)
	comprada = true

static func gorjeta_acesso() -> int:
	return GORJETA_ACESSO if comprada else 0
