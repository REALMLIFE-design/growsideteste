class_name MolduraDeFotoDoPonto
extends RefCounted

## Fatia 2642: a moldura de foto na parede do ponto, retrato do dono antigo que virou patrimônio da vila

const PRECO_MOLDFOTO := 6775
const GORJETA_MOLDFOTO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_MOLDFOTO)
	comprada = true

static func gorjeta_moldfoto() -> int:
	return GORJETA_MOLDFOTO if comprada else 0
