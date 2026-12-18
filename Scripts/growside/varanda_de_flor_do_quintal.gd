class_name VarandaDeFlorDoQuintal
extends RefCounted

## Fatia 1861: a varanda de flor do quintal enchia o muro de cor na primavera e a visita que parava na varanda de flor do quintal ia embora com um mudinho e cada visita rendia prata

const PRECO_varandaflor := 4432
const GORJETA_varandaflor := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_varandaflor)
	comprada = true

static func gorjeta_varandaflor() -> int:
	return GORJETA_varandaflor if comprada else 0
