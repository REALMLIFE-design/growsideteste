class_name VentosaDoCartazDoPonto
extends RefCounted

## Fatia 3520: Ventosa do cartaz, a ventosa do cartaz no ponto segurava o aviso na parede e resistia a chuva.

const PRECO_CARTAZ := 9183
const GORJETA_CARTAZ := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CARTAZ)
	comprada = true

static func gorjeta_cartaz() -> int:
	return GORJETA_CARTAZ if comprada else 0
