class_name CadeadoDaGuichetaDoPonto
extends RefCounted

## Fatia 3397: O cadeado enferrujado da guicheta, que fecha na hora do almoço e abre no grito de 'chave, Nino'.

const PRECO_CADEADOGUICHETA := 9040
const GORJETA_CADEADOGUICHETA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CADEADOGUICHETA)
	comprada = true

static func gorjeta_cadeadoguicheta() -> int:
	return GORJETA_CADEADOGUICHETA if comprada else 0
