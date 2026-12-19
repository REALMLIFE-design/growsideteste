class_name TorniqueteDoPonto
extends RefCounted

## Fatia 3601: Torniquete do Ponto, O torniquete do ponto de venda controlava a entrada dos passageiros na plataforma..

const PRECO_ACESSO := 9264
const GORJETA_ACESSO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ACESSO)
	comprada = true

static func gorjeta_acesso() -> int:
	return GORJETA_ACESSO if comprada else 0
