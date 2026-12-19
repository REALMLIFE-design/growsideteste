class_name MoedorDeGraosDoBar
extends RefCounted

## Fatia 3992: Moedor de Graos do Bar, Os graos eram moidos para as bebidas do bar..

const PRECO_GRAOS := 9655
const GORJETA_GRAOS := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_GRAOS)
	comprada = true

static func gorjeta_graos() -> int:
	return GORJETA_GRAOS if comprada else 0
