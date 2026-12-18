class_name BanquetaDaGuichetaDoPonto
extends RefCounted

## Fatia 3172: banqueta alta onde a guicheta senta no fim do turno

const PRECO_BANQUETAGUICHETA := 8365
const GORJETA_BANQUETAGUICHETA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BANQUETAGUICHETA)
	comprada = true

static func gorjeta_banquetaguicheta() -> int:
	return GORJETA_BANQUETAGUICHETA if comprada else 0
