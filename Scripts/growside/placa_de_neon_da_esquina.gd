class_name PlacaDeNeonDaEsquina
extends RefCounted

## Fatia 3580: Placa de Neon da Esquina, A placa de neon da esquina piscava o nome da banca mesmo de madrugada..

const PRECO_NEON := 9243
const GORJETA_NEON := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_NEON)
	comprada = true

static func gorjeta_neon() -> int:
	return GORJETA_NEON if comprada else 0
