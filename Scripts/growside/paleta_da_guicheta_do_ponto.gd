class_name PaletaDaGuichetaDoPonto
extends RefCounted

## Fatia 3252: paleta de madeira onde a guicheta apoia o caderno de linha

const PRECO_PALETAGUICHETA := 8605
const GORJETA_PALETAGUICHETA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_PALETAGUICHETA)
	comprada = true

static func gorjeta_paletaguicheta() -> int:
	return GORJETA_PALETAGUICHETA if comprada else 0
