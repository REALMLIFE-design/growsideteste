class_name CestoDoPaoDaEsquina
extends RefCounted

## Fatia 3409: Cesto do pão, o cesto de pão quente na banca da esquina cheirava pão fresco para toda a rua.

const PRECO_CESTOPAO := 9072
const GORJETA_CESTOPAO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CESTOPAO)
	comprada = true

static func gorjeta_cestopao() -> int:
	return GORJETA_CESTOPAO if comprada else 0
