class_name MuralDeAvisosDaEsquina
extends RefCounted

## Fatia 4005: Mural de Avisos da Esquina, O mural de avisos da esquina exibia os recados da banca..

const PRECO_MURAL_AVISOS := 9668
const GORJETA_MURAL_AVISOS := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_MURAL_AVISOS)
	comprada = true

static func gorjeta_mural_avisos() -> int:
	return GORJETA_MURAL_AVISOS if comprada else 0
