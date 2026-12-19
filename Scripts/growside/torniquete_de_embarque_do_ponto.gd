class_name TorniqueteDeEmbarqueDoPonto
extends RefCounted

## Fatia 3864: Torniquete de Embarque do Ponto, O torniquete de embarque do ponto controlava a entrada dos passageiros..

const PRECO_TORNIQUETE := 9527
const GORJETA_TORNIQUETE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TORNIQUETE)
	comprada = true

static func gorjeta_torniquete() -> int:
	return GORJETA_TORNIQUETE if comprada else 0
