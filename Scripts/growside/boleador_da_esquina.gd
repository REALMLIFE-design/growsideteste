class_name BoleadorDaEsquina
extends RefCounted

## Fatia 1994: o boleador da esquina rodava na jogada do meio fio com o giro cego da tarde e a molecada que laçou no boleador da esquina trocou a bola emprestada do jogo e cada visita rendia prata

const PRECO_BOLEADOR := 4831
const GORJETA_BOLEADOR := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_BOLEADOR)
	comprada = true

static func gorjeta_boleador() -> int:
	return GORJETA_BOLEADOR if comprada else 0
