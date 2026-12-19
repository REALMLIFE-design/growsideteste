class_name MamadeiraDosPintinhosDoQuintal
extends RefCounted

## Fatia 2051: a mamadeira dos pintinhos do quintal alimentou a ninhada fraca com o bico recortado de sempre e a visita que aqueceu a mamadeira dos pintinhos do quintal e cada visita rendia prata

const PRECO_MAMADEIRAPINTINHOS := 5002
const GORJETA_MAMADEIRAPINTINHOS := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_MAMADEIRAPINTINHOS)
	comprada = true

static func gorjeta_mamadeirapintinhos() -> int:
	return GORJETA_MAMADEIRAPINTINHOS if comprada else 0
