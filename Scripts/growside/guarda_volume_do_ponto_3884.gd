class_name GuardaVolumeDoPontoLote3884
extends RefCounted

## Fatia 3884: Guarda Volume do Ponto, O guarda volume do ponto organizava os volumes de embarque..

const PRECO_VOLUMES := 9547
const GORJETA_VOLUMES := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_VOLUMES)
	comprada = true

static func gorjeta_volumes() -> int:
	return GORJETA_VOLUMES if comprada else 0
