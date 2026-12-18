class_name AbridorDaGuichetaDoPonto
extends RefCounted

## Fatia 3212: abridor pregado na guicheta pra abrir a garrafa do motorista

const PRECO_ABRIDORGUICHETA := 8485
const GORJETA_ABRIDORGUICHETA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ABRIDORGUICHETA)
	comprada = true

static func gorjeta_abridorguicheta() -> int:
	return GORJETA_ABRIDORGUICHETA if comprada else 0
