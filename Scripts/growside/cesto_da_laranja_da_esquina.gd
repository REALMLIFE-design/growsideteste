class_name CestoDaLaranjaDaEsquina
extends RefCounted

## Fatia 3009: o cesto da laranja da esquina de vime claro empilhava a piramide da banca e a visita que tirou do cesto da laranja levou a do fundo mais doce de sempre e cada visita rendia prata

const PRECO_CESTOLARANJA := 7876
const GORJETA_CESTOLARANJA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CESTOLARANJA)
	comprada = true

static func gorjeta_cestolaranja() -> int:
	return GORJETA_CESTOLARANJA if comprada else 0
