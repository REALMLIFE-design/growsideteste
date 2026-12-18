class_name ChapeuDePalhaDaEsquina
extends RefCounted

## Fatia 2809: o chapeu de palha da esquina abanava na cabeça do feirante no sol do meio dia e a visita que emprestava o chapeu de palha pro sol da fila levava o causo do sol quente e cada visita rendia prata

const PRECO_CHAPEUPALHA := 7276
const GORJETA_CHAPEUPALHA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CHAPEUPALHA)
	comprada = true

static func gorjeta_chapeupalha() -> int:
	return GORJETA_CHAPEUPALHA if comprada else 0
