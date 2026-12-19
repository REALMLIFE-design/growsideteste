class_name ArruelaDaGuichetaDoPonto
extends RefCounted

## Fatia 3347: A arruela lisa da guicheta do ponto, disco pequeno que segura o aperto da porca velha.

const PRECO_ARRUELAGUICHETA := 8890
const GORJETA_ARRUELAGUICHETA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ARRUELAGUICHETA)
	comprada = true

static func gorjeta_arruelaguicheta() -> int:
	return GORJETA_ARRUELAGUICHETA if comprada else 0
