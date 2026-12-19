class_name CanteiroDeFlorDaEsquina
extends RefCounted

## Fatia 2649: o canteiro de flor da esquina plantado pela dona Cida, alecrim e amor-perfeito que perfumava a calçada

const PRECO_CANTEIRO := 6796
const GORJETA_CANTEIRO := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_CANTEIRO)
	comprada = true

static func gorjeta_canteiro() -> int:
	return GORJETA_CANTEIRO if comprada else 0
