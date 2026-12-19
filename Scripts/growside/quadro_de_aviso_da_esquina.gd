class_name QuadroDeAvisoDaEsquina
extends RefCounted

## Fatia 1359: o quadro de aviso na parede da esquina pregava o recado da vila inteira e a visita que lia o quadro ficava sabendo da festa antes do rádio contar e cada visita rendia prata

const PRECO_QUADRO := 2926
const GORJETA_QUADRO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_QUADRO)
	comprada = true

static func gorjeta_quadro() -> int:
	return GORJETA_QUADRO if comprada else 0
