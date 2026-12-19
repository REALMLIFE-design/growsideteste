class_name CopoTermicoDoPonto
extends RefCounted

## Fatia 2407: O copo termico de tampa apertada, guardado atras do balcao, que mantem o cafe quente da manha ate a ultima partida de domino da tarde.

const PRECO_copotermico := 6070
const GORJETA_copotermico := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_copotermico)
	comprada = true

static func gorjeta_copotermico() -> int:
	return GORJETA_copotermico if comprada else 0
