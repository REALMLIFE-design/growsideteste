class_name ManilhaDaEsquina
extends RefCounted

## Fatia 2539: A manilha da esquina, de barro quebrado no encanamento, que ja alagou a rua inteira e virou lenda da vizinhanca.

const PRECO_manilha := 6466
const GORJETA_manilha := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_manilha)
	comprada = true

static func gorjeta_manilha() -> int:
	return GORJETA_manilha if comprada else 0
