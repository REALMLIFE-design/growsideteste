class_name FosforoDaGuichetaDoPonto
extends RefCounted

## Fatia 3277: caixa de fosforo que a guicheta guarda pra acender o lampiao

const PRECO_FOSFOROGUICHETA := 8680
const GORJETA_FOSFOROGUICHETA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FOSFOROGUICHETA)
	comprada = true

static func gorjeta_fosforoguicheta() -> int:
	return GORJETA_FOSFOROGUICHETA if comprada else 0
