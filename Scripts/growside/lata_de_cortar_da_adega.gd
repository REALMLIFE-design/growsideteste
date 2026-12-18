class_name LataDeCortarDaAdega
extends RefCounted

## Fatia 2545: A lata de cortar da adega, cortada com faca, onde o queijo e a linguica esperam a hora de entrar no pão.

const PRECO_latcortar := 6484
const GORJETA_latcortar := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_latcortar)
	comprada = true

static func gorjeta_latcortar() -> int:
	return GORJETA_latcortar if comprada else 0
