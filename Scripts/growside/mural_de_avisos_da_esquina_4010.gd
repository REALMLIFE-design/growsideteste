class_name MuralDeAvisosDaEsquinaLote4010
extends RefCounted

## Fatia 4010: Mural de Avisos da Esquina, O mural de avisos da esquina exibia os recados da banca..

const PRECO_MURAL_AVISOS_4010 := 9673
const GORJETA_MURAL_AVISOS_4010 := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_MURAL_AVISOS_4010)
	comprada = true

static func gorjeta_mural_avisos_4010() -> int:
	return GORJETA_MURAL_AVISOS_4010 if comprada else 0
