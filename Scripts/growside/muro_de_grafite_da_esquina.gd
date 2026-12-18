class_name MuroDeGrafiteDaEsquina
extends RefCounted

## Fatia 2634: o muro de grafite da esquina, pintado pelos meninos da vila e renovado a cada festanca

const PRECO_MUROGRAFITE := 6751
const GORJETA_MUROGRAFITE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_MUROGRAFITE)
	comprada = true

static func gorjeta_murografite() -> int:
	return GORJETA_MUROGRAFITE if comprada else 0
