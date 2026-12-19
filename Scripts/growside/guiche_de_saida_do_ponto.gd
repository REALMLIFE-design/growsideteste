class_name GuicheDeSaidaDoPonto
extends RefCounted

## Fatia 3974: Guiche de Saida do Ponto, O guiche de saida do ponto organizava as passagens de retorno..

const PRECO_GUICHE_SAIDA := 9637
const GORJETA_GUICHE_SAIDA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_GUICHE_SAIDA)
	comprada = true

static func gorjeta_guiche_saida() -> int:
	return GORJETA_GUICHE_SAIDA if comprada else 0
