class_name TarpDeTempestadeDaEsquina
extends RefCounted

## Fatia 3790: Tarp de Tempestade da Esquina, O tarp de tempestade da esquina protegia a banca nos dias de chuva forte..

const PRECO_TEMPESTADE := 9453
const GORJETA_TEMPESTADE := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_TEMPESTADE)
	comprada = true

static func gorjeta_tempestade() -> int:
	return GORJETA_TEMPESTADE if comprada else 0
