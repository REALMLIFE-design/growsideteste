class_name GeladeiraCervejeiraDoBar
extends RefCounted

## Fatia 2433: A geladeira cervejeira de porta de vidro, coberta de adesivos de marcas antigas, sempre gelada no ponto exato da casa.

const PRECO_gelcervej := 6148
const GORJETA_gelcervej := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_gelcervej)
	comprada = true

static func gorjeta_gelcervej() -> int:
	return GORJETA_gelcervej if comprada else 0
