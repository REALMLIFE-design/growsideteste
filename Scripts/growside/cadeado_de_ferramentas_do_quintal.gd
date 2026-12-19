class_name CadeadoDeFerramentasDoQuintal
extends RefCounted

## Fatia 3848: Cadeado de Ferramentas do Quintal, O cadeado de ferramentas do quintal protegia os utensilios da dona..

const PRECO_FERRAMENTAS := 9511
const GORJETA_FERRAMENTAS := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_FERRAMENTAS)
	comprada = true

static func gorjeta_ferramentas() -> int:
	return GORJETA_FERRAMENTAS if comprada else 0
