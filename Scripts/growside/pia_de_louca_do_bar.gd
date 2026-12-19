class_name PiaDeLoucaDoBar
extends RefCounted

## Fatia 2473: A pia de louca rachada do bar, onde o copo lava primeiro sujo de brilho e o dono jura que tem alma de fregues antigo.

const PRECO_pialouca := 6268
const GORJETA_pialouca := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_pialouca)
	comprada = true

static func gorjeta_pialouca() -> int:
	return GORJETA_pialouca if comprada else 0
