class_name BorboletárioDaAdega
extends RefCounted

## Fatia 1495: o borboletário de vidro na janela da adega guardava as asas que o vento trazia e a visita que olhava o borboletário ficava em silêncio admirando a coleção e cada visita rendia prata

const PRECO_borboletario := 3334
const GORJETA_borboletario := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_borboletario)
	comprada = true

static func gorjeta_borboletario() -> int:
	return GORJETA_borboletario if comprada else 0
