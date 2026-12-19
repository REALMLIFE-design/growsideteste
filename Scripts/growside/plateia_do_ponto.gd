class_name PlateiaDoPonto
extends RefCounted

## Fatia 3656: Plateia do Ponto, A plateia do ponto de venda oferecia lugar confortavel para a espera..

const PRECO_ASSENTO := 9319
const GORJETA_ASSENTO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_ASSENTO)
	comprada = true

static func gorjeta_assento() -> int:
	return GORJETA_ASSENTO if comprada else 0
