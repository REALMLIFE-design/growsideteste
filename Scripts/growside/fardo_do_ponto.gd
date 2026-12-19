class_name FardoDoPonto
extends RefCounted

## Fatia 1642: o fardo do ponto chegava do caminhão da distribuidora no fundo da loja e a visita que via o fardo abrir sabia que a mercadoria nova chegou e cada visita rendia prata

const PRECO_fardo := 3775
const GORJETA_fardo := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_fardo)
	comprada = true

static func gorjeta_fardo() -> int:
	return GORJETA_fardo if comprada else 0
