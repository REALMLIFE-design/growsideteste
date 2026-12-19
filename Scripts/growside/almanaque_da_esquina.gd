class_name AlmanaqueDaEsquina
extends RefCounted

## Fatia 3674: Almanaque da Esquina, O almanaque da esquina trazia as previsoes do tempo para a visita..

const PRECO_LEITURA := 9337
const GORJETA_LEITURA := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_LEITURA)
	comprada = true

static func gorjeta_leitura() -> int:
	return GORJETA_LEITURA if comprada else 0
