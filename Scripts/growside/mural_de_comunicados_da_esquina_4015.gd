class_name MuralDeComunicadosDaEsquinaLote4015
extends RefCounted

## Fatia 4015: Mural de Comunicados da Esquina, O mural de comunicados da esquina exibia os recados da banca..

const PRECO_MURAL_COMUNICADOS_4015 := 9678
const GORJETA_MURAL_COMUNICADOS_4015 := 11

static var comprada := false

static func comprar() -> void:
	Grana.gastar(PRECO_MURAL_COMUNICADOS_4015)
	comprada = true

static func gorjeta_mural_comunicados_4015() -> int:
	return GORJETA_MURAL_COMUNICADOS_4015 if comprada else 0
