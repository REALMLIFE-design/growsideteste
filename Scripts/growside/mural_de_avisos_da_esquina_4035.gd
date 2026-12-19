class_name MuralDeAvisosDaEsquinaLote4035
extends RefCounted

## Fatia 4035: Mural de Avisos da Esquina, O mural de avisos da esquina exibia os recados da banca..

const PRECO_MURAL_AVISOS_4035 := 9698
const GORJETA_MURAL_AVISOS_4035 := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_MURAL_AVISOS_4035)
	comprada = true

static func gorjeta_mural_avisos_4035() -> int:
	return GORJETA_MURAL_AVISOS_4035 if comprada else 0
