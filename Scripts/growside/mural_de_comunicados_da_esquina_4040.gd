class_name MuralDeComunicadosDaEsquinaLote4040
extends RefCounted

## Fatia 4040: Mural de Comunicados da Esquina, O mural de comunicados da esquina exibia os recados da banca..

const PRECO_MURAL_COMUNICADOS_4040 := 9703
const GORJETA_MURAL_COMUNICADOS_4040 := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_MURAL_COMUNICADOS_4040)
	comprada = true

static func gorjeta_mural_comunicados_4040() -> int:
	return GORJETA_MURAL_COMUNICADOS_4040 if comprada else 0
