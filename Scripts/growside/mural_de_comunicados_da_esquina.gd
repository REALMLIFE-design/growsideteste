class_name MuralDeComunicadosDaEsquina
extends RefCounted

## Fatia 4000: Mural de Comunicados da Esquina, O mural de comunicados da esquina exibia os recados da banca..

const PRECO_MURAL_COMUNICADOS := 9663
const GORJETA_MURAL_COMUNICADOS := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_MURAL_COMUNICADOS)
	comprada = true

static func gorjeta_mural_comunicados() -> int:
	return GORJETA_MURAL_COMUNICADOS if comprada else 0
